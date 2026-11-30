-- | 2D grids stored as maps from points to cells.
--
-- A point is @(x, y)@. @x@ grows to the right and @y@ grows down, the
-- same as the puzzle text.
module AoC.Grid
  ( Point
  , Grid
  , parseGrid
  , showGrid
  , addP
  , manhattan
  , dirs4
  , dirs8
  , neighbours4
  , neighbours8
  , turnLeft
  , turnRight
  ) where

import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

type Point = (Int, Int)

type Grid = Map Point Char

-- | Read a block of text into a grid. The top-left character is @(0, 0)@.
parseGrid :: String -> Grid
parseGrid s =
  Map.fromList
    [((x, y), c) | (y, row) <- zip [0 ..] (lines s), (x, c) <- zip [0 ..] row]

-- | Draw a grid as text. Points with no value use the fill character.
showGrid :: Char -> Map Point Char -> String
showGrid fill g
  | Map.null g = ""
  | otherwise =
      unlines
        [ [Map.findWithDefault fill (x, y) g | x <- [minimum xs .. maximum xs]]
        | y <- [minimum ys .. maximum ys]
        ]
  where
    xs = map fst (Map.keys g)
    ys = map snd (Map.keys g)

addP :: Point -> Point -> Point
addP (a, b) (c, d) = (a + c, b + d)

manhattan :: Point -> Point -> Int
manhattan (a, b) (c, d) = abs (a - c) + abs (b - d)

-- | Up, right, down, left.
dirs4 :: [Point]
dirs4 = [(0, -1), (1, 0), (0, 1), (-1, 0)]

-- | The four straight directions and the four diagonals.
dirs8 :: [Point]
dirs8 = [(dx, dy) | dx <- [-1, 0, 1], dy <- [-1, 0, 1], (dx, dy) /= (0, 0)]

neighbours4 :: Point -> [Point]
neighbours4 p = map (addP p) dirs4

neighbours8 :: Point -> [Point]
neighbours8 p = map (addP p) dirs8

-- | Turn a direction 90 degrees to the left (anticlockwise on screen).
turnLeft :: Point -> Point
turnLeft (dx, dy) = (dy, -dx)

-- | Turn a direction 90 degrees to the right (clockwise on screen).
turnRight :: Point -> Point
turnRight (dx, dy) = (-dy, dx)
