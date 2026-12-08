module AOC2026.Day05 (
  part1,
  part2,
)
where

import Control.Monad (replicateM)
import Data.IntSet qualified as S
import Data.Text qualified as T
import Text.Parsec qualified as P
import Util.MathUtils (countDigits, decToOctInt, replaceDigits)
import Util.ParseUtils (parseAoCInput)

part1 :: T.Text -> Int
part1 input = S.foldr (+) 0 . S.fromList $ foldl pressButton 0 <$> (replicateM 3 btns ++ replicateM 2 btns ++ replicateM 1 btns)
 where
  btns = parseButtons input

part2 :: T.Text -> Int
part2 input = S.foldr (+) 0 $ findAll buttons (S.singleton 0) [0]
 where
  buttons = parseButtons input

data Button = Append Int | Mult Int | Div Int | Replace Int Int | Oct | Bksp deriving (Show, Eq)

findAll :: [Button] -> S.IntSet -> [Int] -> S.IntSet
findAll _ seen [] = seen
findAll btns seen (x : xs) = findAll btns newSeen newXs
 where
  xPresses = pressButton' x <$> btns
  pressButton' curr b = let v = pressButton curr b in if v > 9999 then curr else v
  (newSeen, newXs) = foldr (\e acc@(seen', xs') -> if S.member e seen' then acc else (S.insert e seen', e : xs')) (seen, xs) xPresses

pressButton :: Int -> Button -> Int
pressButton curr btn =
  case btn of
    Append a -> curr * (10 ^ countDigits a) + a
    Mult a -> curr * a
    Div a -> curr `div` a
    Replace a b -> replaceDigits curr a b
    Oct -> decToOctInt curr
    Bksp -> curr `div` 10

parseButtons :: T.Text -> [Button]
parseButtons input = parseAoCInput input buttonsParser "parseButtons:hs:2026:05"
 where
  numParser = read <$> P.many1 P.digit
  appendParser = Append <$> (P.char '[' *> numParser <* P.char ']')
  multParser = Mult <$> (P.string "[*" *> numParser <* P.char ']')
  divParser = Div <$> (P.string "[/" *> numParser <* P.char ']')
  replaceParser = Replace <$> (P.char '[' *> numParser <* P.string "->") <*> numParser <* P.char ']'
  octParser = Oct <$ P.string "[oct]"
  bkspParser = Bksp <$ P.string "[bksp]"
  buttonParser = P.choice $ P.try <$> [appendParser, multParser, divParser, replaceParser, octParser, bkspParser]
  buttonsParser = (buttonParser `P.sepBy1` P.space) <* P.optional P.newline
