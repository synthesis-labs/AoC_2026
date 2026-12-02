module Day01 (solution, parse, part1, part2) where

import AoC
import Data.List (group, sortOn, sort)
import Data.Ord (Down (..))

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = [Int]

parse :: String -> Input
parse = ints

topBy :: Ord k => ([Int] -> k) -> Int -> [Int] -> [Int]
topBy key n = map head . take n . sortOn key . group . sort

top3 = topBy (Down . length) 3
bot3 = topBy (length) 3

getMax :: Int -> [Int] -> [Int]
getMax count = map head . take count . sortOn (Down . length) . group . sort

getMin :: Int -> [Int] -> [Int]
getMin count = map head . take count . sortOn length . group . sort

part1 :: Input -> Int
part1 = foldl ((*)) 1 . top3

part2 :: Input -> Int
part2 = foldl ((*)) 1 . bot3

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
      (Just "193050")
  ]
