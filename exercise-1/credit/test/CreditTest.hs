module CreditTest (tests) where

import Credit (validate)
import Test.HUnit (Test (TestList), (~:), (~?=))

-- | Test cases for the Credit.validate function.
testCases :: [(Integer, Bool)]
testCases =
  [ (4012888888881881, True),
    (4012888888881882, False),
    (79927398713, True),
    (79927398714, False),
    (0, False),
    (-123, False)
  ]

-- | Test the Credit.validate function.
tests :: Test
tests =
  TestList
    [ "validate " ++ show input ~: validate input ~?= expected
    | (input, expected) <- testCases
    ]
