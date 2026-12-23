module DecimalTest (tests) where

import Decimal (isDecimal)
import Test.HUnit (Test (TestList), (~:), (~?=))

-- | Test cases for the Decimal.isDecimal function.
testCases :: [(String, Bool)]
testCases =
  [ ("123456789", True),
    ("0", True),
    ("000123", True),
    ("", False),
    ("-123", False),
    ("+123", False),
    ("12.34", False),
    ("0xFF", False),
    ("0o17", False),
    ("12a34", False),
    ("123 ", False),
    (" 123", False),
    ("12 34", False)
  ]

-- | Test the Decimal.isDecimal function.
tests :: Test
tests =
  TestList
    [ "isDecimal " ++ show input ~: isDecimal input ~?= expected
    | (input, expected) <- testCases
    ]
