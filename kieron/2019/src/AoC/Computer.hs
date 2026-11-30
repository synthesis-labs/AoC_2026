module AoC.Computer where

import AoC

import Control.Lens

import Data.IntMap.Strict qualified as IntMap
import Control.Monad.State.Strict (State, put, get, runState, execState)

import Debug.Trace

import AoC.Parse

instance Answer Machine

data MachineState
  = Halted
  | Blocking
  deriving (Show, Eq)

data Machine = Machine
  { mem     :: [Int]
  , pc      :: Int
  , inputs  :: [Int]
  , outputs :: [Int]
  }
  deriving Show

data Mode = Position | Immediate
  deriving (Show, Eq)

data Op = Add | Mul | Input | Output | Halt | JumpTrue | JumpFalse | LessThan | Equals
  deriving (Show, Eq)

patch :: Int -> Int -> State [Int] ()
patch noun verb = do
  prog <- get
  put $ prog & ix 1 .~ noun & ix 2 .~ verb


decode :: Int -> (Op, [Mode])
decode instr = (op, map mode [100, 1000, 10000])
  where
    op = case instr `mod` 100 of
      1 -> Add
      2 -> Mul
      3 -> Input
      4 -> Output
      5 -> JumpTrue
      6 -> JumpFalse
      7 -> LessThan
      8 -> Equals
      99 -> Halt
      n -> error ("invalid opcode " <> show n)
    mode d = case (instr `div` d) `mod` 10 of
      0 -> Position
      1 -> Immediate
      m -> error ("invalid mode " <> show m)

step :: Int -> State Machine ([Int], MachineState)
step pc = do
  machine <- get
  let prog = mem machine
      (op, modes) = decode (prog ^?! ix pc)

      param n = case modes ^?! ix (n - 1) of
        Position -> prog ^?! ix raw
        Immediate -> raw
        where raw = prog ^?! ix (pc + n)

      arith f = do
        let dest = prog ^?! ix (pc + 3)
        put machine { mem = prog & ix dest .~ f (param 1) (param 2), pc = pc + 4 }
        step $ pc + 4  

  traceShowM (pc, op, modes, inputs machine, outputs machine)
  case op of
    Add -> arith (+)
    Mul -> arith (*)
    Input -> do
      let dest = prog ^?! ix (pc + 1)
      case (inputs machine) of
        val : rest -> do 
          put machine { mem = prog & ix dest .~ val, inputs = rest, pc = pc + 2 }      
          step $ pc + 2          
        -- stuff -> error ("no more inputs" <> show stuff)
        _ -> do pure (outputs machine, Blocking)
      
    Output -> do
      put machine { outputs = (outputs machine) ++ [param 1] }
      step $ pc + 2
    JumpTrue -> do
      put machine { pc = pc' }
      step $ pc'
      where
        pc' = if param 1 /= 0 then param 2 else pc + 3
    JumpFalse -> do
      put machine { pc = pc' }
      step $ pc'
      where
        pc' = if param 1 == 0 then param 2 else pc + 3
    LessThan -> arith (\a b -> fromEnum (a < b))    
    Equals -> arith (\a  b -> fromEnum (a == b))
    Halt -> pure (outputs machine, Halted)
