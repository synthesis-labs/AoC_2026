module Day06 (solution, parse, part1, part2) where

import AoC

import qualified Data.Map.Strict as M
import Data.Tree (Tree (..), unfoldTree, drawTree, flatten)
import Data.Foldable (asum, find, minimumBy, maximumBy)
import Data.Maybe (fromJust)
import Data.List (intersect)
import Data.Ord (comparing)
import Debug.Trace (trace, traceShow, traceShowId)

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = Tree (String, Int)

toTree :: M.Map String String -> Tree (String, Int)
toTree parentOf = unfoldTree step ("COM", 0)
  where
    children = M.fromListWith (++) [(p, [c]) | (c, p) <- M.toList parentOf]
    step (n, d) = ((n, d), [(c, d + 1) | c <- M.findWithDefault [] n children])


parse :: String -> Input
parse i = do
  let l = lines i
      mapped = map (\[parent, child] -> (child, parent)) (map (splitOn ")") l)
  toTree (M.fromList(mapped))

countDepths :: Tree (String, Int) -> Int
countDepths tree = depth + sum (map countDepths (subForest tree))
  where (_, depth) = rootLabel tree
  

findPathToRoot :: (String, Int) -> [(String, Int)] -> Tree (String, Int) ->  Maybe [(String, Int)]
findPathToRoot node path t  = do
  let (label, depth) = rootLabel t
      (targetLabel, targetDepth) = node

  if label == targetLabel then
    Just (path)
  else if depth <= targetDepth then
    asum (map (findPathToRoot node (path ++ [(rootLabel t)])) (subForest t))
  else
    Nothing
    
findPath :: String -> String -> Tree (String, Int) -> Int
findPath start end tree = do
  let sNode = fromJust ((find (\(name, _) -> name == start) tree))
      eNode = fromJust ((find (\(name, _) -> name == end) tree))

  case (findPathToRoot sNode [] tree, findPathToRoot eNode [] tree) of
    (Just(sPath), Just(ePath)) -> do
        traceShow (sDepth, eDepth, commonDepth)        
          ((sDepth - commonDepth - 1) + (eDepth - commonDepth - 1))
        where
          sDepth = snd sNode
          eDepth = snd eNode
          commonDepth = snd (maximumBy (comparing snd) (sPath `intersect` ePath))
    _ -> error ("no")

  

part1 :: Input -> Int
part1 = countDepths

part2 :: Input -> Int
part2 = findPath "YOU" "SAN" 

-- part2 = findPath "YOU" "SAN"

-- | Examples from the puzzle text: input, expected part 1, expected part 2.
examples :: [Example]
examples =
  [ -- Example
    --   ( unlines
    --       [ "first line"
    --       , "second line"
    --       ]
    --   )
    --   (Just "42")
    --   Nothing
    Example
      ( unlines
          [
            "COM)B"
          , "B)C"
          , "C)D"
          , "D)E"
          , "E)F"
          , "B)G"
          , "G)H"
          , "D)I"
          , "E)J"
          , "J)K"
          , "K)L"
          ]
      )
      (Just "42")
      Nothing
    , Example
        ( unlines
          [
            "COM)B"
            ,"B)C"
            ,"C)D"
            ,"D)E"
            ,"E)F"
            ,"B)G"
            ,"G)H"
            ,"D)I"
            ,"E)J"
            ,"J)K"
            ,"K)L"
            ,"K)YOU"
            ,"I)SAN"
          ]
        )
        Nothing
        (Just "4")
  ]
