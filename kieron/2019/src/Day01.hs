module Day01 (solution, parse, part1, part2) where

import AoC

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = [Int]

parse :: String -> Input
parse = ints

calcFuel :: Int -> Int
calcFuel = subtract 2 . (`div` 3)

calcMoreFuel :: Int -> Int
calcMoreFuel weight
  | fuel <= 0 = 0
  | otherwise = fuel + calcMoreFuel fuel
  where
    fuel = calcFuel weight

-- point free version of calcMoreFuel
calcMoreFuelPointFree :: Int -> Int
calcMoreFuelPointFree = sum . takeWhile(> 0) . drop 1 . iterate calcFuel

part1 :: Input -> Int
part1 = sum . map calcFuel

part2 :: Input -> Int
part2 = sum . map calcMoreFuelPointFree

-- | Examples from the puzzle text: input, expected part 1, expected part 2.
examples :: [Example]
examples =
  [ -- Example
    --   ( unlines
    --       [ "first line"
    --       , "second line"
    --       ]
    --   )
    --   (Just "42")
    --   Nothing
    Example "12" (Just "2") Nothing,
    Example "14" (Just "2") Nothing,
    Example "1969" (Just "654") Nothing,
    Example "100756" (Just "33583") Nothing,
    Example "14" Nothing (Just "2"),
    Example "1969" Nothing (Just "966"),
    Example "100756" Nothing (Just "50346")
  ]
