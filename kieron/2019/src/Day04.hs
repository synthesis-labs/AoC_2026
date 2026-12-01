module Day04 (solution, parse, part1, part2) where

import AoC

import Data.List (group)

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = (Int, Int)

parse :: String -> Input
parse s = case break (== '-') s of
  (a, '-':b) -> (read a, read b)
  _          -> error ("bad range :" ++ s)

is6digits :: String -> Bool
is6digits = (== 6) . length

pairs :: [a] -> [(a, a)]
pairs s = zip s (drop 1 s)

hasDouble :: String -> Bool
hasDouble = any (uncurry (==)) . pairs

hasExactDouble :: String -> Bool
hasExactDouble = any ((== 2) . length) . group

neverDecrease :: String -> Bool
neverDecrease = all (uncurry (<=)) . pairs

isValid :: String -> Bool
isValid = and . sequence [is6digits, hasDouble, neverDecrease]

isMoreValid :: String -> Bool
isMoreValid = and . sequence [is6digits, hasExactDouble, neverDecrease]

part1 :: Input -> Int
part1 (l, r) = length (filter isValid (map show [l .. r]))

part2 :: Input -> Int
part2 (l, r) = length (filter isMoreValid (map show [l .. r]))

-- | Examples from the puzzle text: input, expected part 1, expected part 2.
examples :: [Example]
examples =
  [ 
  --   Example "111111" (Just "1") Nothing
  -- , Example "223450" (Just "0") Nothing
  -- , Example "123789" (Just "0") Nothing
  ]
