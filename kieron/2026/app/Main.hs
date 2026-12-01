module Main (main) where

import AoC (Answer (..), Example (..), Solution (..))
import Control.Exception (evaluate)
import Control.Monad (forM_)
import Data.Char (isSpace)
import Data.List (dropWhileEnd)
import Data.IntMap.Strict qualified as IntMap
import Days (days)
import GHC.Clock (getMonotonicTime)
import System.Directory (doesFileExist)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (BufferMode (..), hSetBuffering, hSetEncoding, stdout, utf8)
import Text.Printf (printf)
import Text.Read (readMaybe)

main :: IO ()
main = do
  hSetBuffering stdout NoBuffering
  hSetEncoding stdout utf8
  getArgs >>= \case
    ["all"] -> forM_ (IntMap.toList days) $ \(n, s) -> runInput n s (inputPath n)
    [d] -> withDay d $ \n s -> runExamples s >> runInput n s (inputPath n)
    [d, "-e"] -> withDay d $ \_ s -> runExamples s
    [d, "-i", file] -> withDay d $ \n s -> runInput n s file
    _ -> usage

usage :: IO ()
usage = do
  putStr . unlines $
    [ "usage:"
    , "  aoc DAY           check the examples, then solve input/dayNN.txt"
    , "  aoc DAY -e        check the examples only"
    , "  aoc DAY -i FILE   solve FILE"
    , "  aoc all           solve every day"
    ]
  exitFailure

withDay :: String -> (Int -> Solution -> IO ()) -> IO ()
withDay arg k = case readMaybe arg of
  Nothing -> usage
  Just n -> case IntMap.lookup n days of
    Just s -> k n s
    Nothing -> do
      printf "Day %d does not exist yet. Create it with: scripts/new-day %d\n" n n
      exitFailure

inputPath :: Int -> FilePath
inputPath = printf "input/day%02d.txt"

-- | Solve one part. The time includes parsing the input.
runPart :: Solution -> String -> Int -> IO (Maybe String, Double)
runPart (Solution parse p1 p2 _) raw = \case
  1 -> timed (p1 (parse raw))
  _ -> timed (p2 (parse raw))

timed :: Answer a => a -> IO (Maybe String, Double)
timed a = do
  t0 <- getMonotonicTime
  r <- evaluate (if isSolved a then Just (display a) else Nothing)
  _ <- evaluate (maybe 0 length r)
  t1 <- getMonotonicTime
  pure (r, t1 - t0)

runInput :: Int -> Solution -> FilePath -> IO ()
runInput n s file = do
  exists <- doesFileExist file
  if not exists
    then printf "Day %02d: %s not found. Fetch it with: scripts/fetch %d\n" n file n
    else do
      raw <- readFile file
      printf "Day %02d (%s)\n" n file
      forM_ [1, 2] $ \p -> runPart s raw p >>= printPart p

printPart :: Int -> (Maybe String, Double) -> IO ()
printPart p = \case
  (Nothing, _) -> printf "  part %d: -\n" p
  (Just v, t)
    | '\n' `elem` tidy v -> printf "  part %d: (%s)\n%s\n" p (showTime t) (tidy v)
    | otherwise -> printf "  part %d: %-24s (%s)\n" p (tidy v) (showTime t)

showTime :: Double -> String
showTime t
  | t < 1 = printf "%.1f ms" (t * 1000)
  | otherwise = printf "%.2f s" t

runExamples :: Solution -> IO ()
runExamples s@(Solution _ _ _ examples)
  | null examples = putStrLn "No examples."
  | otherwise = forM_ (zip [1 :: Int ..] examples) $ \(i, Example raw e1 e2) -> do
      r1 <- check 1 raw e1
      r2 <- check 2 raw e2
      printf "Example %d:  %s  %s\n" i r1 r2
  where
    check :: Int -> String -> Maybe String -> IO String
    check p raw = \case
      Nothing -> pure (printf "part %d -" p)
      Just expected ->
        runPart s raw p >>= \case
          (Nothing, _) -> pure (printf "part %d not solved" p)
          (Just got, _)
            | tidy got == tidy expected -> pure (printf "part %d ✓" p)
            | any ('\n' `elem`) [tidy got, tidy expected] ->
                pure (printf "part %d ✗\nexpected:\n%s\ngot:\n%s\n" p (tidy expected) (tidy got))
            | otherwise -> pure (printf "part %d ✗ (expected %s, got %s)" p (tidy expected) (tidy got))

-- | Remove leading blank lines and trailing whitespace. Leading spaces on
-- the first line stay, so grid answers keep their shape.
tidy :: String -> String
tidy = dropWhileEnd isSpace . dropWhile (== '\n')
