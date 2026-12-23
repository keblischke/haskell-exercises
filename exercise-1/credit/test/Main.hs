module Main (main) where

import CreditTest qualified
import DecimalTest qualified
import Test.HUnit (Test (TestList), runTestTTAndExit)

main :: IO ()
main =
  runTestTTAndExit $
    TestList
      [ CreditTest.tests,
        DecimalTest.tests
      ]
