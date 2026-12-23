module HanoiTest (tests) where

import Hanoi (Move, solve)
import Test.HUnit (Test (TestList), (~:), (~?=))

-- | Test cases for the Hanoi.solve function.
testCases :: [(Integer, [Move])]
testCases =
  [ (-1, []),
    (0, []),
    (1, [("A", "C")]),
    (2, [("A", "B"), ("A", "C"), ("B", "C")]),
    (3, [("A", "C"), ("A", "B"), ("C", "B"), ("A", "C"), ("B", "A"), ("B", "C"), ("A", "C")])
  ]

-- | Test the Hanoi.solve function.
tests :: Test
tests =
  TestList
    [ "solve " ++ show n ~: solve n "A" "B" "C" ~?= expected
    | (n, expected) <- testCases
    ]
