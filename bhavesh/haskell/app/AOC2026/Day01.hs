module AOC2026.Day01 (
  part1,
  part2,
)
where

import Data.List (sortBy)
import Data.Map qualified as M
import Data.Ord (Down (Down), comparing)
import Data.Text qualified as T
import Text.Parsec qualified as P
import Util.ParseUtils (parseAoCInput)

part1 :: T.Text -> Int
part1 input = foldr ((*) . fst) 1 top3
 where
  top3 = take 3 $ sortBy (comparing (Down . snd)) $ M.toList counts
  counts = foldl (\cache x -> M.insertWith (+) x (1 :: Int) cache) M.empty $ parseIds input

part2 :: T.Text -> Int
part2 input = foldr ((*) . fst) 1 bottom3
 where
  bottom3 = take 3 $ sortBy (comparing snd) $ M.toList counts
  counts = foldl (\cache x -> M.insertWith (+) x (1 :: Int) cache) M.empty $ parseIds input

parseIds :: T.Text -> [Int]
parseIds input = parseAoCInput input idsParser "parseIds:hs:2026:01"
 where
  numParser = read <$> P.many1 P.digit
  idsParser = P.many1 $ numParser <* P.optional P.newline
