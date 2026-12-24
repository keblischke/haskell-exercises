module Main (main) where

import Credit (validate)
import Decimal (isDecimal)
import System.IO (hFlush, stdout)

-- | Reads a credit card number and validates it.
main :: IO ()
main = do
  putStrLn
    "################################\n\
    \# Credit Card Number Validator #\n\
    \################################\n"

  putStr "Credit card number: "
  hFlush stdout
  input <- getLine

  if isDecimal input
    then putStrLn (if validate (read input) then "Valid" else "Invalid")
    else putStrLn "Expected decimal digits only."
