# TypeScript console project

## Purpose

Run a calculation while working on an Advent of Code solution and see its result immediately in the terminal.

## Scope

Multiple TypeScript exercise folders, each with its own `main.ts` entry point and output.

## Functional requirements

The program must read whitespace-separated numbers from `day01/part01/input.txt` and print the result on one line. The calculation must depend only on the numbers passed to it.

`npm start -- <exercise-folder>` must run ESLint and stop on a lint error, compile that folder's `main.ts`, and execute its output. The rules reject `let`, `var`, mutations such as array pushes and property assignments, and imperative loops.

## Non-functional requirements

Running the program should take one command after installing dependencies.

## Acceptance criteria

Running `npm start -- day01/part01` compiles and runs `day01/part01/main.ts`. Running the command with a different exercise folder compiles and runs that folder's `main.ts` instead.

## Open questions

None.
