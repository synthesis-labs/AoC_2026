module DayXX (solution, parse, part1, part2) where

import AoC

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = [String]

parse :: String -> Input
parse = lines

part1 :: Input -> Unsolved
part1 _ = Unsolved

part2 :: Input -> Unsolved
part2 _ = Unsolved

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
  ]
