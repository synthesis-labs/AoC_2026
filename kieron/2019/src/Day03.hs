module Day03 (solution, parse, part1, part2) where

import AoC
import Data.Set qualified as Set
import Data.Map.Strict qualified as Map
-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

data Dir = U | R | D | L
  deriving (Show, Eq)

type Move = (Dir, Int)

type Wire = [Move]

type Input = [Wire]


parseMove :: String -> Move
parseMove (c : digits) = (toDir c, read digits)
  where
    toDir 'U' = U
    toDir 'R' = R
    toDir 'D' = D
    toDir 'L' = L
    toDir x = error ("bad direction: " <> [x])
parseMove "" = error ("empty move")

parse :: String -> Input
parse = map (map parseMove . splitOn ",") . lines

delta :: Dir -> Point
delta U = (0, -1)
delta R = (1,  0)
delta D = (0,  1)
delta L = (-1, 0)

steps :: Move -> [Point]
steps (d, n) = replicate n (delta d)

path :: Wire -> [Point]
path = scanl1 addP . concatMap steps

stepCounts :: Wire -> Map.Map Point Int
stepCounts w = Map.fromListWith min (zip (path w) [1 ..])

part1 :: Input -> Int
part1 wires = minimum (Set.map (manhattan (0, 0)) (Set.intersection a b))
  where
    a = Set.fromList (path (wires !! 0))
    b = Set.fromList (path (wires !! 1))

part2 :: Input -> Int
part2 wires = minimum (Map.intersectionWith (+) a b)
  where
    a = stepCounts (wires !! 0)
    b = stepCounts (wires !! 1)

-- | Examples from the puzzle text: input, expected part 1, expected part 2.
examples :: [Example]
examples =
  [ Example (unlines 
  [ "R75,D30,R83,U83,L12,D49,R71,U7,L72"
  , "U62,R66,U55,R34,D71,R55,D58,R83"
  ]) (Just "159") (Just "610")

  , Example (unlines 
  [ "R98,U47,R26,D63,R33,U87,L62,D20,R33,U53,R51"
  , "U98,R91,D20,R16,D67,R40,U7,R15,U6,R7"
  ]) (Just "135") (Just "410")
  ]
