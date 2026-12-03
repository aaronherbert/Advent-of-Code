module Main (main) where

import Data.Array.Unboxed

main :: IO ()
main = do
  s <- getContents
  let ls = filter (not . null) (lines s)
      h = length ls
      w = length (head ls)
      g :: UArray Int Bool
      g = listArray (0, h * w - 1) (concatMap (map (== '#')) ls)
      t x y = g ! (y * w + x)
      sq x y a b =
        t (x + a) (y + b) && t (x + a - b) (y + a + b) && t (x - b) (y + a)
      p2 = length
        [ ()
        | y <- [0 .. h - 1], x <- [0 .. w - 1], t x y
        , a <- [1 .. w - 1 - x]
        , b <- [0 .. min x (h - 1 - y - a)]
        , sq x y a b ]
      p1 = length
        [ ()
        | y <- [0 .. h - 1], x <- [0 .. w - 1], t x y
        , a <- [1 .. min (w - 1 - x) (h - 1 - y)]
        , sq x y a 0 ]
  print p1
  print p2
