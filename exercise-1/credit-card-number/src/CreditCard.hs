module CreditCard (validate) where

-- | Validates a credit card number with the Luhn algorithm.
validate :: Integer -> Bool
validate n
  | n <= 0 = False
  | otherwise = (sumDigits . doubleEveryOther . toDigitsRev) n `mod` 10 == 0

-- | Sums all digits of all numbers in a list.
sumDigits :: [Integer] -> Integer
sumDigits = sum . concatMap toDigits

-- | Doubles every second element, starting with the second.
doubleEveryOther :: [Integer] -> [Integer]
doubleEveryOther [] = []
doubleEveryOther [x] = [x]
doubleEveryOther (x : y : xs) = x : (y * 2) : doubleEveryOther xs

-- | Creates a list from every digit in a number.
toDigits :: Integer -> [Integer]
toDigits = reverse . toDigitsRev

-- | Creates a list from every digit in a number in reversed order.
toDigitsRev :: Integer -> [Integer]
toDigitsRev n
  | n <= 0 = []
  | otherwise = lastDigit n : toDigitsRev (dropLastDigit n)

-- | Gets the last digit of a number.
lastDigit :: Integer -> Integer
lastDigit n
  | n < 0 = 0
  | otherwise = n `mod` 10

-- | Removes the last digit of a number.
dropLastDigit :: Integer -> Integer
dropLastDigit n
  | n <= 0 = 0
  | otherwise = n `div` 10
