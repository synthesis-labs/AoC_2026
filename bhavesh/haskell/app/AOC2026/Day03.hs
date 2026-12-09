module AOC2026.Day03 (
  part1,
  part2,
)
where

import Data.Text qualified as T
import Data.Vector qualified as V
import Util.GridUtils.Coord (Coord (Coord))
import Util.GridUtils.Grid qualified as G

part1 :: T.Text -> Int
part1 input = foldr (\(e, _) acc -> acc + countSquares gridInfo topLefts e) 0 topLefts
 where
  topLefts = V.filter (\(_, c') -> c' == '#') g
  gridInfo@(g, _, _) = G.parseGrid id input

part2 :: T.Text -> Int
part2 input = foldr (\(e, _) acc -> acc + countSquares' gridInfo topLefts e) 0 topLefts
 where
  topLefts = V.filter (\(_, c') -> c' == '#') g
  gridInfo@(g, _, _) = G.parseGrid id input

countSquares :: G.GridInfo Char -> V.Vector (Coord, Char) -> Coord -> Int
countSquares gi trees (Coord x y) = foldr (\p acc -> if isSquare p then acc + 1 else acc) 0 rightPoints
 where
  rightPoints = V.filter (\(Coord x' y', _) -> x == x' && y' > y) trees
  isSquare (Coord _ ry, _) =
    (G.inBounds gi bottomLeft && G.inBounds gi bottomRight) && (G.findValByCoord gi bottomLeft == '#' && G.findValByCoord gi bottomRight == '#')
   where
    bottomLeft = Coord (x + ry - y) y
    bottomRight = Coord (x + ry - y) ry

countSquares' :: G.GridInfo Char -> V.Vector (Coord, Char) -> Coord -> Int
countSquares' gi trees (Coord x1 y1) = foldr (\(p, _) acc -> if isSquare p then acc + 1 else acc) 0 rightPoints
 where
  rightPoints = V.filter (\(Coord x' y', _) -> x1 <= x' && y' > y1) trees
  isSquare (Coord x2 y2) =
    (G.inBounds gi bottomLeft && G.inBounds gi bottomRight) && (G.findValByCoord gi bottomLeft == '#' && G.findValByCoord gi bottomRight == '#')
   where
    bottomLeft = Coord (x1 + (y2 - y1)) (y1 - (x2 - x1))
    bottomRight = Coord (x2 + (y2 - y1)) (y2 - (x2 - x1))
