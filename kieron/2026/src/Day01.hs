module Day01 (solution, parse, part1, part2) where

import AoC
import Data.List (sortBy, nub, group, sortOn)
import Data.Ord (comparing, Down (..))

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = [Int]

parse :: String -> Input
parse = ints

getMax :: [Int] -> Int -> [Int]
getMax input count = map head (take count (sortOn (Down . length) (group (sortBy compare input))))

getMin :: [Int] -> Int -> [Int]
getMin input count = map head (take count (sortOn (length) (group (sortBy compare input))))


part1 :: Input -> Int
part1 = foldl (\acc x -> acc * x) 1 . (`getMax` 3)

part2 :: Input -> Int
part2 = foldl (\acc x -> acc * x) 1 . (`getMin` 3)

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
    Example
      ( unlines
        [ "57"
        , "57"
        , "55"
        , "57"
        , "76"
        , "78"
        , "57"
        , "45"
        , "43"
        , "78"
        , "43"
        , "76"
        , "43"
        , "78"
        , "57"
        , "45"
        , "57"
        , "76"
        , "43"
        , "43"
        , "76"
        ]
      )
      (Just "186276")
      Nothing
  ]
