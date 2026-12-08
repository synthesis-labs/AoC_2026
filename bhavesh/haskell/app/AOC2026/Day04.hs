
module AOC2026.Day04 (
  part1,
  part2,
)
where

import Data.Map qualified as M
import Data.Set qualified as S
import Data.Text qualified as T

part1 :: T.Text -> Int
part1 input = foldr (\s acc -> acc + shortestSequence s) 0 $ lines $ T.unpack input

part2 :: T.Text -> Int
part2 = shortestSequence . concat . lines . T.unpack

shortestSequence :: String -> Int
shortestSequence barcode = go 1
 where
  xs = [0 .. length barcode]
  go n
    | any (> 1) counts = go (n + 1)
    | otherwise = M.size counts
   where
    cols = (\(c, v) -> (c, [v])) <$> zip [x `mod` n | x <- xs] barcode
    counts = M.map (S.size . S.fromList . filter (/= '?')) $ M.fromListWith (++) cols
