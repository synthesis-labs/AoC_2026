# Advent of Code 2026 tasks.
#
#   make new           create the next day (or: make new DAY=5)
#   make test          check the examples for the latest day (or: make test DAY=5)
#   make run           check the examples, then solve the input
#   make input         fetch the input only
#   make all           solve every day
#   make build         compile everything
#   make repl          open ghci with the latest day loaded (or: make repl DAY=5)
#   make clean         remove build output
#
# DAY defaults to the highest src/DayNN.hs. For `make new` it defaults to
# the day after that.

LATEST := $(shell ls src/Day[0-9][0-9].hs 2>/dev/null | sed 's/[^0-9]//g' | sort -n | tail -1 | sed 's/^0*//')
LATEST := $(or $(LATEST),0)
DAY    ?= $(LATEST)
NEXT   := $(if $(filter command line environment,$(origin DAY)),$(DAY),$(shell echo $$(($(LATEST) + 1))))

.PHONY: new test run input all build repl clean

new:
	scripts/new-day $(NEXT)

test:
	cabal run -v0 aoc -- $(DAY) -e

run:
	cabal run -v0 aoc -- $(DAY)

input:
	scripts/fetch $(DAY)

all:
	cabal run -v0 aoc -- all

build:
	cabal build

# GHCi runs with the default-extensions from aoc.cabal. Keep the -X flags
# below in sync with that list. `cabal exec` makes the build-depends visible.
repl:
	cabal build -v0 --only-dependencies lib:aoc
	cabal exec -v0 -- ghci -isrc -XGHC2021 -XLambdaCase -XMultiWayIf -Wall src/Day$(shell printf '%02d' $(DAY)).hs

clean:
	cabal clean
