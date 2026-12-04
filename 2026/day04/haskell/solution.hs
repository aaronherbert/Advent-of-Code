module Main (main) where

import qualified Data.ByteString.Char8 as B
import Data.Array.ST
import Data.Array.Base (unsafeRead, unsafeWrite)
import Control.Monad.ST

ok :: B.ByteString -> Int -> Bool
ok s p = runST $ do
  arr <- newArray (0, p - 1) '\0' :: ST s (STUArray s Int Char)
  let n = B.length s
      go !i !r
        | i >= n = return True
        | otherwise = do
            let c = B.index s i
                r' = if r + 1 == p then 0 else r + 1
            if c == '?'
              then go (i + 1) r'
              else do
                v <- unsafeRead arr r
                if v == '\0'
                  then unsafeWrite arr r c >> go (i + 1) r'
                  else if v == c then go (i + 1) r' else return False
  go 0 0

minP :: B.ByteString -> Int
minP s
  | B.null s = 0
  | otherwise = head [p | p <- [1 .. B.length s], ok s p]

main :: IO ()
main = do
  inp <- B.getContents
  let ls = filter (not . B.null) (map (B.filter (`elem` "roygbv?")) (B.lines inp))
  print (sum (map minP ls))
  print (minP (B.concat ls))
