module Util.MathUtils where

import Data.List (nub)
import GHC.Float (floorDouble)

isqrt :: (Integral a) => a -> a
isqrt = floorDouble . sqrt . fromIntegral

factors :: (Integral a) => a -> [a]
factors n = nub . concat $ [[x, q] | x <- [1 .. isqrt n], let (q, r) = divMod n x, r == 0]

isPerfectSquare :: (Integral a) => a -> Bool
isPerfectSquare n = root * root == n
 where
  root = isqrt n

countDigits :: (Integral a) => a -> Int
countDigits n
  | abs n < 10 = 1
  | otherwise = 1 + countDigits (abs n `div` 10)

replaceDigits :: Int -> Int -> Int -> Int
replaceDigits n a b
  | n < 0 = negate (replaceDigits (abs n) a b)
  | n < 10 = swap n
  | otherwise = replaceDigits (n `div` 10) a b * 10 + swap (n `mod` 10)
 where
  swap d = if d == a then b else d

decToOctInt :: Int -> Int
decToOctInt 0 = 0
decToOctInt n = (n `mod` 8) + 10 * decToOctInt (n `div` 8)
