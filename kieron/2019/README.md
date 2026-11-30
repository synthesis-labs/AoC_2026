# Advent of Code 2019 (Haskell)

## Daily loop

```sh
scripts/new-day 1        # create src/Day01.hs, register it, fetch the input
cabal run aoc -- 1       # check the examples, then solve input/day01.txt
cabal run aoc -- 1 -e    # check the examples only
cabal run aoc -- 1 -i input/test.txt   # solve another input file
cabal run aoc -- all     # solve every day
```

For quick experiments, use the REPL:

```sh
make repl                -- loads the latest day (or: make repl DAY=1)
ghci> part1 . parse <$> readFile "input/day01.txt"
ghci> :r                 -- reload after you edit
```

## Writing a day

Each `src/DayNN.hs` has `parse`, `part1`, `part2` and `examples`:

- `parse` turns the raw input text into whatever type suits the puzzle.
- `part1` and `part2` can return `Int`, `Integer`, `String` or `Char`.
  Return `Unsolved` until you have an answer. To print another type, add
  an `Answer` instance in `src/AoC.hs`.
- `examples` holds examples from the puzzle text. Each one is the input,
  the expected part 1 answer, and the expected part 2 answer, all as
  strings. Use `Nothing` when an example does not apply to a part.

The times the runner prints include parsing.

## Helpers

`import AoC` gives you:

| Module | Contents |
| --- | --- |
| `AoC.Util` | `ints`, `naturals`, `countIf`, `freqs`, `applyN`, `fixpoint`, `trim`, `splitOn`, `chunksOf` |
| `AoC.Grid` | `Point` as `(x, y)` with `y` down, `parseGrid`, `showGrid`, `neighbours4`, `neighbours8`, `manhattan`, `turnLeft`, `turnRight` |
| `AoC.Search` | `bfs`, `dijkstra` |

`import AoC.Parse` adds megaparsec with `parseOrDie`, `lexeme`, `symbol`,
`int` and `natural`.

Other packages ready to import: `containers`, `array`, `mtl`, `split`.
To add more, put them in `build-depends` in `aoc.cabal`.

## Inputs

`scripts/fetch DAY` downloads an input. It needs your session cookie from
adventofcode.com (browser dev tools, cookie `session`). Put it in
`.aoc-session` or set `AOC_SESSION`. AoC asks automated tools to identify
themselves, so set `AOC_USER_AGENT` to something with your contact
details. Inputs are cached in `input/` and are never downloaded twice.

`input/` and `.aoc-session` are in `.gitignore`. AoC asks people not to
publish their inputs.

## A new year

Copy this folder without `dist-newstyle/`, `input/` and `src/Day*.hs`,
name the copy after the year (for example `2026`), and run
`scripts/new-day 1`. The fetch script reads the year from the folder name.
