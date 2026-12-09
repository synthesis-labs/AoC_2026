module AOC2026.Day04 (
  part1,
  part2,
)
where

import Control.Monad (foldM)
import Data.IntMap qualified as M
import Data.Maybe (isJust)
import Data.Text qualified as T

part1 :: T.Text -> Int
part1 = foldr ((+) . shortestSequence) 0 . lines . T.unpack

part2 :: T.Text -> Int
part2 = shortestSequence . concat . lines . T.unpack

shortestSequence :: String -> Int
shortestSequence barcode = until fits (+ 1) 1
 where
  fits n = isJust $ foldM (step n) (0, M.empty) barcode
  step n (col, seen) c
    | c == '?' = Just (next, seen)
    | Just c' <- M.lookup col seen, c' /= c = Nothing
    | otherwise = Just (next, M.insert col c seen)
   where
    next = if col + 1 == n then 0 else col + 1
