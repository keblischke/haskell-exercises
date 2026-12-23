module Main (main) where

import Data.Foldable (forM_)
import Hanoi (solve)
import System.IO (hFlush, stdout)
import Text.Read (readMaybe)

-- | Solve a "Towers of Hanoi" game.
main :: IO ()
main = do
  putStrLn
    "###################\n\
    \# Towers of Hanoi #\n\
    \###################\n"

  putStr "Number of discs: "
  hFlush stdout
  input <- getLine

  case readMaybe input :: Maybe Integer of
    Just discs -> forM_ (solve discs "A" "B" "C") $ \(from, to) -> putStrLn (from ++ " -> " ++ to)
    Nothing -> putStrLn "Not a valid number."
