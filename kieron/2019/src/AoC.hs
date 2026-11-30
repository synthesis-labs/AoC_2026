{-# LANGUAGE DefaultSignatures #-}
-- | Everything a day module needs. Each day does @import AoC@.
module AoC
  ( -- * Solutions
    Solution (Solution)
  , Example (Example)
  , Answer (..)
  , Unsolved (..)
    -- * Helpers
  , module AoC.Grid
  , module AoC.Search
  , module AoC.Util
  ) where

import AoC.Grid
import AoC.Search
import AoC.Util

-- | One day of the puzzle: a parser, the two parts, and the examples.
--
-- > solution = Solution parse part1 part2 examples
--
-- The parts can return any type with an 'Answer' instance.
data Solution = forall input a b. (Answer a, Answer b) =>
  Solution (String -> input) (input -> a) (input -> b) [Example]

-- | An example from the puzzle text: the input, the expected answer for
-- part 1, and the expected answer for part 2. Use 'Nothing' when the
-- example does not apply to that part.
data Example = Example String (Maybe String) (Maybe String)

-- | A value the runner can print as an answer.
class Answer a where
  display :: a -> String
  default display :: Show a => a -> String
  display = show
  isSolved :: a -> Bool
  isSolved _ = True

instance Answer Int
instance Answer Integer
instance Answer Double 
instance Answer Char where display c = [c]
instance Answer String where display = id

-- | Return this from a part you have not solved yet.
data Unsolved = Unsolved

instance Answer Unsolved where
  display _ = "not solved"
  isSolved _ = False
