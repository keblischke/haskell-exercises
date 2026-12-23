module Decimal (isDecimal) where

import Data.Char (isDigit)

-- | Checks whether a string only contains decimal digits.
isDecimal :: String -> Bool
isDecimal s = not (null s) && all isDigit s
