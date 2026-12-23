module Main (main) where

import CreditCard (validate)
import Decimal (isDecimal)
import System.Environment (getArgs)

-- | Takes a credit card number as command-line argument and validates it.
main :: IO ()
main = do
  args <- getArgs
  case args of
    [n]
      | isDecimal n -> (print . validate . read) n
      | otherwise -> putStrLn "Expected decimal digits only."
    _ -> putStrLn "Usage: validate-credit-card-number <digits>"
