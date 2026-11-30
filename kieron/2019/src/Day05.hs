module Day05 (solution, parse, part1, part2) where

import AoC

import AoC.Computer

import Control.Lens

import Data.IntMap.Strict qualified as IntMap
import Control.Monad.State.Strict (State, put, get, runState, execState)

import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = [Int]

parse :: String -> Input
parse = parseOrDie (int `sepBy` char ',')

part1 :: Input -> Machine
part1 m = do
  let a = execState (step 0) (Machine m 0 [1] [])
  a 

part2 :: Input -> Machine
part2 m = execState (step 0) (Machine m 0 [5] [])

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
    -- Example "1,0,0,0,99" (Just "2") Nothing,
    -- Example "2,3,0,3,99" (Just "2") Nothing,
    -- Example "2,4,4,5,99,0" (Just "2") Nothing,
    -- Example "1,1,1,4,99,5,6,0,99" (Just "30") Nothing    

  ]
