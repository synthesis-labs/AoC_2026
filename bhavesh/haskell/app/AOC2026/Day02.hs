module AOC2026.Day02 (
  part1,
  part2,
)
where

import Data.List (group, sortBy)
import Data.Ord (comparing)
import Data.Text qualified as T

part1 :: T.Text -> Int
part1 input = calcDist 0 road 0 $ T.unpack input
 where
  road = cycle "roygbv"

part2 :: T.Text -> Int
part2 input = sum $ (\e -> (length e * 6) - 1) <$> group bestInput
 where
  bestInput = getBestProgram $ T.unpack input

calcDist :: Int -> String -> Int -> String -> Int
calcDist d _ _ [] = d - 1
calcDist d road pointer (x : xs)
  | road !! pointer == x = calcDist (d + 1) road (pointer + 1) xs
  | otherwise = calcDist (d + 1) road (pointer + 1) (x : xs)

getBestProgram :: [Char] -> [Char]
getBestProgram = sortBy (comparing rank)
 where
  rank w = length $ takeWhile (/= w) "rvbgyo"
