module Day02 (solution, parse, part1, part2, runProgram) where

import AoC

import Data.IntMap.Strict qualified as IntMap
import Control.Monad.State (State, put, get, runState)

-- import AoC.Parse

data Intcode = Add Int Int Int 
  | Multiply Int Int Int 
  | Halt
  deriving (Show, Eq)

data Machine = Machine
  { pc :: Int
  , mem :: IntMap.IntMap Int
  }
  deriving Show


setValue :: Int -> State Int ()
setValue x = do
  put x
  return ()

incrValue :: State Int ()
incrValue = do
  x <- get
  put (x+1)
  return ()

program :: State Int ()
program = do
  setValue 10
  incrValue
  incrValue
  return ()

runProgram :: IO ()
runProgram = do
  let (x, s) = runState program 0
  print s
  return ()

execute :: Intcode -> Machine -> Machine
execute (Add a b c) m = binaryOperator (+) a b c m
execute (Multiply a b c) m = binaryOperator (*) a b c m
execute Halt m = m

binaryOperator :: (Int -> Int -> Int) -> Int -> Int -> Int -> Machine -> Machine
binaryOperator op a b c m = m { mem = IntMap.insert c value (mem m), pc = pc m + 4 }
  where 
    value = (mem m IntMap.! a) `op` (mem m IntMap.! b)

decode :: IntMap.IntMap Int -> Int -> Intcode
decode memory i = case memory IntMap.! i of
  1 -> Add (at 1) (at 2) (at 3)
  2 -> Multiply (at 1) (at 2) (at 3)
  99 -> Halt
  op -> error ("Unknown opcode " <> show op)
  where
    at k = memory IntMap.! (i + k)

step :: Machine -> Maybe Machine
step m = case (decode (mem m) (pc m)) of
  Halt -> Nothing
  instr -> Just (execute instr m)

run :: Machine -> Machine
run m = case step m of
  Nothing -> m
  Just mm -> run mm


solution :: Solution
solution = Solution parse part1 part2 examples

type Input = Machine

parse :: String -> Input
parse i = Machine 
  { mem = IntMap.fromList (zip [0..] (ints i))
  , pc = 0
  }

patch :: Int -> Int -> Machine -> Machine
patch noun verb m = m { mem = (IntMap.insert 1 noun . IntMap.insert 2 verb) (mem m)}

part1 :: Input -> Int
part1 m = mem (run (patch 12 2 m)) IntMap.! 0

part2 :: Input -> Int
part2 m = head
  [ 100 * noun + verb
  | noun <- [0..99]
  , verb <- [0..99] 
  , output noun verb == 19690720
  ]
  where
    output noun verb = mem (run (patch noun verb m)) IntMap.! 0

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
