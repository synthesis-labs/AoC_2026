module AOC2026.Day02 (
  part1,
  part2,
)
where

import Data.Text qualified as T

part1 :: T.Text -> Int
part1 input = calcDist 0 road 0 $ T.unpack input
 where
  road = cycle "roygbv"

part2 :: T.Text -> Int
part2 input = (+ 6) $ calcDist 0 road 0 bestInput
 where
  road = cycle "roygbv"
  bestInput = getBestProgram $ T.unpack input

calcDist :: Int -> String -> Int -> String -> Int
calcDist d _ _ [] = d - 1
calcDist d road pointer (x : xs)
  | road !! pointer == x = calcDist (d + 1) road (pointer + 1) xs
  | otherwise = calcDist (d + 1) road (pointer + 1) (x : xs)

getBestProgram :: [Char] -> [Char]
getBestProgram program = rs <> vs <> bs <> gs <> ys <> os
 where
  rs = filter (== 'r') program
  vs = filter (== 'v') program
  bs = filter (== 'b') program
  gs = filter (== 'g') program
  ys = filter (== 'y') program
  os = filter (== 'o') program

