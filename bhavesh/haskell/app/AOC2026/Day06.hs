
module AOC2026.Day06 (
  part1,
  part2,
)
where

import Data.IntMap qualified as M
import Data.IntSet qualified as S
import Data.Text qualified as T
import Text.Parsec qualified as P
import Util.ParseUtils (parseAoCInput)

part1 :: T.Text -> Int
part1 input = findCenter graph
 where
  graph = parseGraph input

part2 :: T.Text -> Int
part2 input = 0

type Graph = M.IntMap S.IntSet

findCenter :: Graph -> Int
findCenter g = case M.keys connect4s of
  [] -> error "no centre: even-sized grid?"
  [x] -> x
  _ -> findCenter peeled
 where
  connect4s = M.filter ((== 4) . S.size) g
  toPrune = M.keys . M.filter ((<= 3) . S.size)
  pruned = foldr M.delete g $ toPrune g
  peeled = M.map (S.filter (`M.member` pruned)) pruned

parseGraph :: T.Text -> Graph
parseGraph input = M.fromListWith S.union (foldr accumEdges [] edgeMaps)
 where
  accumEdges (v, vs) edges = foldr (\v' acc -> (v, S.singleton v') : (v', S.singleton v) : acc) edges vs
  edgeMaps = parseAoCInput input linesParser "parseEdges:hs:2026:06"
  numParser = read <$> P.many1 P.digit
  lineParser = (,) <$> numParser <* P.char '-' <*> numParser `P.sepBy` P.char ','
  linesParser = P.many1 $ lineParser <* P.optional P.newline
