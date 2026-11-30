module Day07 (solution, parse, part1, part2) where

import AoC

import AoC.Computer
import AoC.Parse 
import Control.Monad.State.Strict (runState)

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = [Int]

getOutput :: [Int] -> Int -> Int -> (Machine, (Int, MachineState))
getOutput program phase input = case runState (step 0) m of
  (([x],state), m) -> (m, (x, state))
  _ -> error ("Expected one output")
  where
    m = Machine program 0 [phase, input] []

testPhaseSettings :: Int -> [Int] -> [Int] ->  Int
testPhaseSettings input program phaseSettings = case phaseSettings of
    (phase:rest) -> testPhaseSettings (fst (snd (getOutput program phase input))) program rest 
    [] -> input

processQueue :: [Machine] -> Int -> Int
processQueue q input = do
  case q of 
    (m:rest) -> do
      case runState (step (pc m)) m { inputs = inputs m ++ [input]} of
        ((output@(_:_), state), next) -> if state == Blocking then processQueue (rest ++ [next]) (last output) else processQueue rest (last output)
        err -> error ("too lazy to sort this now " <> show err)
    _ -> input


parse :: String -> Input
parse = parseOrDie (int `sepBy` char ',')

part1 :: Input -> Int
part1 m = maximum (map (testPhaseSettings 0 m) permutations)
  where
    permutations = [ [a, b, c, d, e] 
      | a <- [0..4]
      , b <- [0..4], b /= a
      , c <- [0..4], c `notElem` [a, b]
      , d <- [0..4], d `notElem` [a, b, c]
      , e <- [0..4], e `notElem` [a, b, c, d]
      ]

part2 :: Input -> Int
part2 m = do
     maximum (map processQueue' (map createMachines permutations))
    where
      processQueue' = \q -> processQueue q 0
      createMachines = \phases -> map (\phase -> Machine m 0 [phase] []) phases
      permutations = [ [a, b, c, d, e] 
        | a <- [5..9]
        , b <- [5..9], b /= a
        , c <- [5..9], c `notElem` [a, b]
        , d <- [5..9], d `notElem` [a, b, c]
        , e <- [5..9], e `notElem` [a, b, c, d]
        ]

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
      ("3,15,3,16,1002,16,10,16,1,16,15,15,4,15,99,0,0")
      (Just "43210")
      Nothing
    , Example
      ("3,23,3,24,1002,24,10,24,1002,23,-1,23,101,5,23,23,1,24,23,23,4,23,99,0,0")
      (Just "54321")
      Nothing
    , Example
      ("3,31,3,32,1002,32,10,32,1001,31,-2,31,1007,31,0,33,1002,33,7,33,1,33,31,31,1,32,31,31,4,31,99,0,0,0")
      (Just "65120")
      Nothing
    , Example
      ("3,26,1001,26,-4,26,3,27,1002,27,2,27,1,27,26,27,4,27,1001,28,-1,28,1005,28,6,99,0,0,5")
      Nothing
      (Just "139629729")
  ]
