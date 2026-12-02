module Main (main) where

import Data.List (elemIndex)
import Data.Maybe (mapMaybe)

dist :: Int -> Int -> Int
dist a b = let d = (b - a) `mod` 6 in if d == 0 then 6 else d

part1 :: [Int] -> Int
part1 = go 0 0
  where
    go !_ !acc [] = acc
    go p acc (c:cs) = go c (acc + dist p c) cs

part2 :: [Int] -> Int
part2 xs = go 0 0 (length xs) counts
  where
    counts = [length (filter (== i) xs) | i <- [0 .. 5]]
    go :: Int -> Int -> Int -> [Int] -> Int
    go !_ !acc 0 _ = acc
    go p acc n cs =
      let k = head [j | j <- [0 .. 5], cs !! ((p - j) `mod` 6) > 0]
          c = (p - k) `mod` 6
          cs' = [if i == c then v - 1 else v | (i, v) <- zip [0 ..] cs]
      in go c (acc + 6 - k) (n - 1) cs'

main :: IO ()
main = do
  s <- getContents
  let xs = mapMaybe (`elemIndex` "roygbv") s
  print (part1 xs)
  print (part2 xs)
