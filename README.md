# Haskell Exercises

This repository contains solutions to the exercises from
[CIS 194 homework assignments](https://www.engineering.upenn.edu/~cis1940/spring13/lectures.html)
from the University of Pennsylvania's Spring 2013 Haskell course.

Each task has its own Cabal package, so you can build and test it independently or
work with the entire collection from the repository root.

## Exercises

| Exercise | Package  | Goal                                                   |
| :------- | :------- | :----------------------------------------------------- |
| 1        | `credit` | Validate a credit card number with the Luhn algorithm. |
| 1        | `hanoi`  | Get all moves to solve a "Towers of Hanoi" game.       |

## Usage

Use GHC and cabal-install to match the development environment. The packages are using
GHC2024 and declare HUnit as a test dependency. Cabal manages the dependencies.

Run these commands from the repository root once the package sources are in place:

```sh
cabal update     # Install/update all dependencies.
cabal build all  # Compile all packages.
cabal test all   # Execute all package tests.
```

To work on a single exercise, use its package name:

```sh
cabal run <package> [-- ...<arg>]                # Recompile and run package.
cabal test <package> --test-show-details=direct  # Run package test.
cabal repl lib:<package>                         # Load package into GHCi REPL.
```
