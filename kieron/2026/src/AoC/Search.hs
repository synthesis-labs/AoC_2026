-- | Graph search over any state type.
module AoC.Search
  ( bfs
  , dijkstra
  ) where

import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Sequence (Seq (..))
import Data.Sequence qualified as Seq
import Data.Set qualified as Set

-- | Breadth-first search. Gives the number of steps from the start to
-- every state it can reach.
bfs :: Ord a => (a -> [a]) -> a -> Map a Int
bfs next start = go (Map.singleton start 0) (Seq.singleton start)
  where
    go seen = \case
      Empty -> seen
      x :<| queue ->
        let d = seen Map.! x
            visit (s, q) y
              | Map.member y s = (s, q)
              | otherwise = (Map.insert y (d + 1) s, q :|> y)
            (seen', queue') = foldl' visit (seen, queue) (next x)
         in go seen' queue'

-- | Dijkstra's algorithm. The step function gives each next state and the
-- cost to move there. Gives the lowest total cost to every state it can
-- reach.
dijkstra :: Ord a => (a -> [(a, Int)]) -> a -> Map a Int
dijkstra next start = go Map.empty (Set.singleton (0, start))
  where
    go done queue = case Set.minView queue of
      Nothing -> done
      Just ((d, x), rest)
        | Map.member x done -> go done rest
        | otherwise ->
            let push q (y, w)
                  | Map.member y done = q
                  | otherwise = Set.insert (d + w, y) q
             in go (Map.insert x d done) (foldl' push rest (next x))
