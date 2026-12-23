module Main (main) where

import HanoiTest qualified
import Test.HUnit (runTestTTAndExit)

main :: IO ()
main = runTestTTAndExit HanoiTest.tests
