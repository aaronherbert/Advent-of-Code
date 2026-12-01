module Main (main) where

import qualified Data.Map.Strict as M
import Data.List (sortOn, foldl')

main :: IO ()
main = do
  s <- getContents
  let xs = map read (words s) :: [Integer]
      m = foldl' (\a x -> M.insertWith (+) x (1::Int) a) M.empty xs
      l = sortOn snd (M.toList m)
      p3 = product . map fst . take 3
  print (p3 (reverse l))
  print (p3 l)
