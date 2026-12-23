module Main (main) where

import CreditCardTest qualified
import DecimalTest qualified
import Test.HUnit (Test (TestList), runTestTTAndExit)

main :: IO ()
main =
  runTestTTAndExit $
    TestList
      [ CreditCardTest.tests,
        DecimalTest.tests
      ]
