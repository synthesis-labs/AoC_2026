import Data.List (foldl')
import qualified Data.Map.Strict as M
import Data.Ratio (denominator, numerator)
import System.Environment (getArgs)
import System.Exit (die)

type Point = (Rational, Rational)

type Known = M.Map String Point

data Instruction
  = At String Point -- name is at point
  | Offset String Point String -- y = x + d
  | Between String String String -- z = (x + y) / 2

-- Parsing ---------------------------------------------------------------

parseLine :: String -> Either String Instruction
parseLine line = case words line of
  [n, "is", "at", c] -> At n <$> point c
  [y, "is", d, "from", x] -> (\p -> Offset y p x) <$> point d
  [z, "is", "between", x, "and", y] -> Right (Between z x y)
  _ -> bad
  where
    bad = Left ("unrecognised instruction: " ++ show line)
    point s = case break (== ',') s of
      (a, ',' : b) -> (,) <$> int a <*> int b
      _ -> bad
    int s = case reads (dropWhile (== '+') s) :: [(Integer, String)] of
      [(n, "")] -> Right (fromInteger n)
      _ -> bad

-- Solving ---------------------------------------------------------------

plus, minus :: Point -> Point -> Point
plus (a, b) (c, d) = (a + c, b + d)
minus (a, b) (c, d) = (a - c, b - d)

scale :: Rational -> Point -> Point
scale k (a, b) = (k * a, k * b)

-- What one instruction can teach us, given what is known so far.
learn :: Known -> Instruction -> Known
learn known (At n p) = M.insert n p known
learn known (Offset y d x) = case (M.lookup x known, M.lookup y known) of
  (Just px, Nothing) -> M.insert y (px `plus` d) known
  (Nothing, Just py) -> M.insert x (py `minus` d) known
  _ -> known
learn known (Between z x y) =
  case (M.lookup z known, M.lookup x known, M.lookup y known) of
    (Nothing, Just px, Just py) -> M.insert z (scale (1 / 2) (px `plus` py)) known
    (Just pz, Just px, Nothing) -> M.insert y (scale 2 pz `minus` px) known
    (Just pz, Nothing, Just py) -> M.insert x (scale 2 pz `minus` py) known
    _ -> known

-- Sweep every instruction, and repeat until a sweep adds nothing new.
solve :: [Instruction] -> Known
solve instructions = go M.empty
  where
    go known
      | M.size known' == M.size known = known
      | otherwise = go known'
      where
        known' = foldl' learn known instructions

-- Output ----------------------------------------------------------------

showPoint :: Point -> String
showPoint (x, y) = coord x ++ "," ++ coord y
  where
    coord c
      | denominator c == 1 = show (numerator c)
      | otherwise = show (fromRational c :: Double)

main :: IO ()
main = do
  args <- getArgs
  (path, names) <- case args of
    [] -> die "usage: runghc LavaFlows.hs input.txt [NAME ...]"
    [p] -> pure (p, ["SHOVEL", "X"])
    (p : ns) -> pure (p, ns)
  text <- readFile path
  instructions <-
    either die pure (traverse parseLine (filter (not . null . words) (lines text)))
  let known = solve instructions
      report name = name ++ ": " ++ maybe "cannot be determined" showPoint (M.lookup name known)
  mapM_ (putStrLn . report) names
