module Main where

import qualified Data.IntSet as S
import Data.List (isPrefixOf)
import Numeric (showOct)

type F = Int -> Int

rd :: String -> Int
rd "" = 0
rd s = read s

replaceAll :: String -> String -> String -> String
replaceAll a b = go
  where
    la = length a
    go [] = []
    go s@(c:cs)
      | not (null a) && a `isPrefixOf` s = b ++ go (drop la s)
      | otherwise = c : go cs

parse :: String -> F
parse w0 = case w of
  "oct" -> \v -> rd (showOct v "")
  "bksp" -> \v -> let s = show v in rd (init s)
  ('*':r) -> let a = rd r in \v -> v * a
  ('/':r) -> let a = rd r in \v -> v `div` a
  _ | (a, '-':'>':b) <- break (== '-') w -> \v -> rd (replaceAll a b (show v))
    | otherwise -> \v -> if v == 0 then rd w else rd (show v ++ w)
  where
    w = filter (`notElem` "[]") w0

main :: IO ()
main = do
  inp <- getContents
  let fs = map parse (words inp)
      step1 s = S.union s (S.fromList [f v | v <- S.toList s, f <- fs])
      p1 = iterate step1 (S.singleton 0) !! 3
      lim f v = let r = f v in if r > 9999 then v else r
      go seen [] = seen
      go seen fr =
        let new = S.fromList [r | v <- fr, f <- fs, let r = lim f v, not (S.member r seen)]
        in go (S.union seen new) (S.toList new)
      p2 = go (S.singleton 0) [0]
  print (sum (S.toList p1))
  print (sum (S.toList p2))
