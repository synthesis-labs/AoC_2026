-- | Megaparsec helpers. Import this in a day module when 'lines' and
-- 'ints' are not enough:
--
-- > import AoC.Parse
-- >
-- > parse :: String -> [(String, Int)]
-- > parse = parseOrDie (line `sepEndBy` newline)
-- >   where line = (,) <$> lexeme (some letterChar) <*> int
--
-- Megaparsec's own @parse@ and @State@ are hidden so they do not clash
-- with names in your day module.
module AoC.Parse
  ( Parser
  , parseOrDie
  , lexeme
  , symbol
  , int
  , natural
  , module Text.Megaparsec
  , module Text.Megaparsec.Char
  ) where

import Data.Void (Void)
import Text.Megaparsec hiding (State, parse)
import Text.Megaparsec qualified as M
import Text.Megaparsec.Char
import Text.Megaparsec.Char.Lexer qualified as L

type Parser = Parsec Void String

-- | Run a parser on the whole input. Trailing whitespace is allowed.
-- Stops the program with a readable error if parsing fails.
parseOrDie :: Parser a -> String -> a
parseOrDie p s =
  either (error . errorBundlePretty) id (M.parse (p <* space <* eof) "input" s)

-- | Run a parser, then skip spaces and tabs (not newlines).
lexeme :: Parser a -> Parser a
lexeme = L.lexeme hspace

-- | Match a fixed string, then skip spaces and tabs (not newlines).
symbol :: String -> Parser String
symbol = L.symbol hspace

-- | A signed integer such as @42@ or @-7@.
int :: Parser Int
int = lexeme (L.signed (pure ()) L.decimal)

-- | An unsigned integer.
natural :: Parser Int
natural = lexeme L.decimal
