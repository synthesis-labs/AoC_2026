module Day02 (solution, parse, part1, part2) where

import AoC
import Data.List (sortOn, elemIndex)
import Data.Ord (Down(Down))

-- import AoC.Parse

solution :: Solution
solution = Solution parse part1 part2 examples

type Input = String

parse :: String -> Input
parse i =  trim i

pathfind :: String -> [Char] -> Int -> Int
pathfind program waypoints distance = case program of
  (next:rest) -> case waypoints of 
    (_:waypoints') -> if head waypoints' == next then pathfind rest waypoints' (distance + 1) else pathfind program waypoints' (distance + 1)
    _ -> distance + 1
  _ -> distance


part1 :: Input -> Int
part1 i = pathfind i (cycle "roygbv") 0

part2 :: Input -> Int
part2 i = pathfind ( sortOn (Down . (`elemIndex` "oygbvr")) i)  (cycle "roygbv") 0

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
      "roygbv"      
      (Just "11")
      Nothing

    , Example
      "vbgyor"
      (Just "30")
      Nothing

    , Example
      "vvvvvv"
      (Just "35")
      Nothing

    , Example
      "rvgovgoggygrgovoogogoygoryryorgyyrrgoygggrvrrvroggrgyrgvoggrygroggrygovrogorggvvoorrggoggrvgoogrggrvyororroovrgvrgroggoyogggvorggyvrovyrrgrorvygggrgvrrgrgroggvvoggyvvrygrogygyyooyvgggogoggygrorooyogrvrggvrrggorogryorrrggogrrrrvyvrrorrrogoygvggvogorgrrvogygroyrygrvooggrrovvoryvorggvyyyrorrgyoorrorrgvrvoggroorovggrgvgrvrgorryogoygvvgoyrrorgrvgyvogorygyrgoorovorgrrrrroyggrvrggyggorgrorgrogvgrrgyrvvygrgyorororggrvyvyooorgggrrygryvoogygggrrryvoyorvvyrgrvogrgggggggovorgvrroyvgvorrrryggogryyoogvyogyrvrrrooogrvorgyogroyoroogroyvgvygovooggrrrrrovrrorggvrggggggyvyvgggoororoorryrgyrgrrvrygogoyggorgyrvgorrrgorgrggoogyyyvgyoroyyyroyogrrvrrggryryyoygogyygrrvrvgrororogvrgggyyvvoovyoryrgooyvyrooyvvogyvrgrrorovygovyoyovygygoygyvgyrvgryorvgrgyvyoogrryyrvrvgrrvrgogorrooooggroryyrgrvyogorrgyyyroyoooorvrooryvogororovyrgyovyggoorrrvgroororgvrvygrgoryrggyoggoggyroogvygooyoggorgovvvoorogvvrogrygrrvgyggorogryrogrovrgrgogygrvyggvyogrgrgogggygoorggovg"
      (Just "3411")
      (Just "5623")

    , Example
      "vrvbvg"
      Nothing
      (Just "33")

    , Example
      "groovyyoyo"
      Nothing
      (Just "55")

    , Example
      "rvgyyyoooo"
      Nothing
      (Just "55")

    , Example
      "roygbvroygbvroygbv"
      Nothing
      (Just "103")

  ]

