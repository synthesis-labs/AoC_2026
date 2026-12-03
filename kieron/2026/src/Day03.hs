module Day03 (solution, parse, part1, part2) where

import AoC
import qualified Data.Map as Map
import Data.Ix (inRange)
import Data.Ord (comparing)
import Data.Foldable (maximumBy)

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = Grid

parse :: String -> Input
parse = parseGrid

findSquares :: Grid -> [Point]
findSquares forest =  [ point 
                      | point <- points
                      , size <- [1 .. maxSize]
                      , let x1 = fst point
                            x2 = x1 + size
                            y1 = snd point
                            y2 = y1 + size
                        in
                          Map.member (x2, y1) forest'
                          && Map.member (x1, y2) forest'
                          && Map.member (x2, y2) forest'
                      ]
                      where
                        points = Map.keys (Map.filter (== '#') forest)
                        forest' = Map.filter (== '#') forest
                        maxSize = snd (maximumBy (comparing snd) points)

findRotatedSquares :: Grid -> [Point]
findRotatedSquares forest =   [ point
                              | point <- points
                              , dx <- [0..maxSize]
                              , dy <- [1..maxSize]

                              , let x1 = fst point
                                    y1 = snd point
                                in
                                  Map.member (x1 + dx, y1 + dy) forest'
                                  && Map.member  (x1 + dx - dy, y1 + dx + dy) forest'
                                  && Map.member  (x1 - dy, y1 + dx) forest'
                                  && (dx,dy) /= (0,0)
                              ]
                              where
                                points = Map.keys (Map.filter (== '#') forest)
                                forest' = Map.filter (== '#') forest
                                maxSize = snd (maximumBy (comparing snd) points)


part1 :: Input -> Int
part1 = length . findSquares

part2 :: Input -> Int
part2 = length . findRotatedSquares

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
          [ "#...#"
          , "....."
          , "....."
          , "....."
          , "#...#"
          ]        
      )
      (Just "1")
      (Just "1")

    , Example
      ( unlines
          [ ".#..#"
          , "....."
          , "....."
          , ".#..#"
          , "....."
          ]
      )
      (Just "1")
      Nothing

    , Example
      ( unlines
          [ "....."
          , "....."
          , ".##.."
          , ".##.."
          , "....."
          ]
      )
      (Just "1")
      Nothing

    , Example
      ( unlines
          [ "#.###"
          , ".##.#"
          , "##.##"
          , ".#.#."
          , ".##.#"
          ]
      )
      (Just "1")
      (Just "5")

    , Example
      ( unlines
          [ "#..#"
          , ".##."
          , ".##."
          , "#..#"
          ]
      )
      (Just "2")
      Nothing

    , Example
      ( unlines
          [ "#...#"
          , "....."
          , "..#.#"
          , "....."
          , "#.#.#"
          ]
      )
      (Just "2")
      Nothing

    , Example
      ( unlines
          [ "#...#.."
          , "......."
          , "..#...#"
          , "......."
          , "#...#.."
          , "......."
          , "..#...#"
          ]
      )
      (Just "2")
      Nothing

    , Example
      ( unlines
          [ ".##.."
          , ".##.#"
          , "....."
          , "#.##."
          , "..##."
          ]
      )
      (Just "2")
      Nothing

    , Example
      ( unlines
          [ "#.#.#"
          , "....."
          , "#.#.#"
          , "....."
          , "#.#.#"
          ]
      )
      (Just "5")
      Nothing

    , Example
      ( unlines
          [ "#####"
          , "#####"
          , "#####"
          , "#####"
          , "#####"
          ]
      )
      (Just "30")
      Nothing

    , Example
      ( unlines
          [ ".#..."
          , "....#"
          , "....."
          , "#...."
          , "...#."
          ]
      )
      Nothing
      (Just "1")

    , Example
      ( unlines
          [ "..#.."
          , "....."
          , "#...#"
          , "....."
          , "..#.."
          ]
      )
      Nothing
      (Just "1")

    , Example
      ( unlines
          [ "....#.."
          , "......."
          , "#......"
          , "......."
          , "......#"
          , "......."
          , "..#...."
          ]
      )
      Nothing
      (Just "1")

    , Example
      ( unlines
          [ "#..#..#"
          , "......."
          , "......."
          , "#..#..#"
          , "......."
          , "......."
          , "#..#..#"
          ]
      )
      Nothing
      (Just "6")

    , Example
      ( unlines
          [ "..#...."
          , "....#.."
          , ".#....#"
          , "...#..."
          , "#....#."
          , "..#...."
          , "....#.."
          ]
      )
      Nothing
      (Just "6")

    , Example
      ( unlines
          [ "#######"
          , "#######"
          , "#######"
          , "#######"
          , "#######"
          , "#######"
          , "#######"
          ]
      )
      Nothing
      (Just "196")
  ]
