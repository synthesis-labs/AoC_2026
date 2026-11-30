module Util.ListUtils
  ( combinations,
    chunksOf,
    slidingWindow,
    mergeRanges,
  )
where

-- implementation of N choose K combinations
-- combinations 2 [1,2,3] -> [[1,2],[1,3],[2,3]]
combinations :: Int -> [a] -> [[a]]
combinations 0 _ = [[]]
combinations _ [] = []
combinations n (x : xs) = map (x :) (combinations (n - 1) xs) ++ combinations n xs

-- chunksOf 3 [1,2,3,4,5,6,7] -> [[1,2,3],[4,5,6],[7]]
chunksOf :: Int -> [a] -> [[a]]
chunksOf n xs = chunksOf' xs []
  where
    chunksOf' [] acc = acc
    chunksOf' xs' acc = chunksOf' (drop n xs') (acc ++ [take n xs'])

-- slidingWindow 3 1 [1,2,3,4,5] -> [[1,2,3],[2,3,4],[3,4,5]]
slidingWindow :: Int -> Int -> [a] -> [[a]]
slidingWindow size step xs
  | length window < size = []
  | otherwise = window : slidingWindow size step (drop step xs)
  where
    window = take size xs

-- mergeRanges takes a list of ranges and merges them into a list of non-overlapping ranges
-- mergeRanges [(1, 3), (2, 4)] [(1, 4), (5, 6)] -> [(1, 4), (5, 6)]
mergeRanges :: (Ord a) => [(a, a)] -> [(a, a)] -> [(a, a)]
mergeRanges [] acc = acc
mergeRanges ((cmin, cmax) : xs) acc =
  if cmin <= pmax
    then mergeRanges xs newAcc
    else mergeRanges xs $ acc ++ [(cmin, cmax)]
  where
    newAcc = take (length acc - 1) acc ++ [(pmin, newMax)]
    newMax = max cmax pmax
    (pmin, pmax) = last acc
