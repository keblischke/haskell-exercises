module Hanoi (Move, Peg, solve) where

-- | A peg in a "Towers of Hanoi" game.
type Peg = String

-- | A move from one peg to another peg in a "Towers of Hanoi" game.
type Move = (Peg, Peg)

-- | Get all moves to solve a "Towers of Hanoi" game with a given number of discs
--   and three pegs.
solve :: Integer -> Peg -> Peg -> Peg -> [Move]
solve n start auxiliary target
  | n <= 0 = []
  | otherwise =
      solve (n - 1) start target auxiliary
        ++ [(start, target)]
        ++ solve (n - 1) auxiliary start target
