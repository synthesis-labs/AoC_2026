-- | Small list and number helpers.
module AoC.Util
  ( countIf
  , ints
  , naturals
  , freqs
  , applyN
  , fixpoint
  , trim
  , splitOn
  , chunksOf
  ) where

import Data.Char (isDigit, isSpace)
import Data.List (dropWhileEnd)
import Data.List.Split (chunksOf, splitOn)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

-- | Count the elements that match the predicate.
countIf :: (a -> Bool) -> [a] -> Int
countIf p = length . filter p

-- | Every integer in a string. A @-@ directly before a digit makes the
-- number negative.
--
-- > ints "x=-3, y=14" == [-3, 14]
--
-- Ranges such as @"10-20"@ give @[10, -20]@. Use 'naturals' for those.
ints :: String -> [Int]
ints = \case
  [] -> []
  '-' : rest@(c : _) | isDigit c -> number negate rest
  s@(c : rest)
    | isDigit c -> number id s
    | otherwise -> ints rest
  where
    number f s = let (ds, rest) = span isDigit s in f (read ds) : ints rest

-- | Every unsigned integer in a string. @naturals "10-20" == [10, 20]@
naturals :: String -> [Int]
naturals = \case
  [] -> []
  s@(c : rest)
    | isDigit c -> let (ds, rest') = span isDigit s in read ds : naturals rest'
    | otherwise -> naturals rest

-- | How many times each element occurs.
freqs :: Ord a => [a] -> Map a Int
freqs = Map.fromListWith (+) . map (,1)

-- | Apply a function @n@ times. Each step is forced, so this is safe for
-- large @n@.
applyN :: Int -> (a -> a) -> a -> a
applyN n f x
  | n <= 0 = x
  | otherwise = let y = f x in y `seq` applyN (n - 1) f y

-- | Apply a function until the value stops changing.
fixpoint :: Eq a => (a -> a) -> a -> a
fixpoint f x = let y = f x in if y == x then x else fixpoint f y

-- | Remove whitespace from both ends.
trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace
