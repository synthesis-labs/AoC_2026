#!/usr/bin/env python3

import sys


def parse(text):
    """Return the set of (row, col) positions that hold a tree."""
    lines = [line.strip() for line in text.splitlines() if line.strip()]
    return {(r, c) for r, line in enumerate(lines) for c, ch in enumerate(line) if ch == "#"}


def count_aligned(trees):
    """Part 1: each tree pair on the same row is a top edge; look for the bottom edge."""
    total = 0
    for (r, c1) in trees:
        for (r2, c2) in trees:
            if r2 == r and c2 > c1:
                size = c2 - c1
                if (r + size, c1) in trees and (r + size, c2) in trees:
                    total += 1
    return total


def count_rotated(trees):
    """Part 2: each ordered tree pair is a side; rotate it 90 degrees to find the other corners."""
    total = 0
    for (r1, c1) in trees:
        for (r2, c2) in trees:
            if (r1, c1) == (r2, c2):
                continue
            dr, dc = r2 - r1, c2 - c1
            if (r1 - dc, c1 + dr) in trees and (r2 - dc, c2 + dr) in trees:
                total += 1
    return total // 4  # each square is found once from each of its 4 sides


if __name__ == "__main__":
    data = open(sys.argv[1]).read() if len(sys.argv) > 1 else sys.stdin.read()
    trees = parse(data)
    print("Part 1:", count_aligned(trees))
    print("Part 2:", count_rotated(trees))