module AOC2026.Day02 (
  part1,
  part2,
)
where

import Data.List (group, sortBy)
import Data.Map qualified as M
import Data.Ord (comparing)
import Data.Text qualified as T

part1 :: T.Text -> Int
part1 input = calcDist 0 'r' $ T.unpack input

part2 :: T.Text -> Int
part2 input = sum $ (\e -> (length e * 6) - 1) <$> group bestInput
 where
  bestInput = sortBy (comparing rank) (T.unpack input)
  rank w = length $ takeWhile (/= w) "rvbgyo"

calcDist :: Int -> Char -> String -> Int
calcDist d _ [] = d
calcDist d px (x : xs) = calcDist (d + stepDist) x xs
 where
  stepDist = case compare (xVal - pxVal) 0 of
    GT -> xVal - pxVal
    EQ -> numWaypoints
    LT -> numWaypoints + (xVal - pxVal)
  pxVal = waypoints M.! px
  xVal = waypoints M.! x
  numWaypoints = M.size waypoints
  waypoints = M.fromList [('r', 1), ('o', 2), ('y', 3), ('g', 4), ('b', 5), ('v', 6)]
