#!/usr/bin/env python3
"""Fancy microwave solver.

Usage:  python3 microwave.py "[9] [*9] [/2] [1->9] [oct] [bksp]"
   or:  python3 microwave.py input.txt
"""
import os
import re
import sys

LIMIT = 9999  # part two: screen shows at most four digits


def parse(text):
    """Turn '[9] [*9] [/2] [1->9] [oct] [bksp]' into a list of functions."""
    buttons = []
    for label in re.findall(r"\[([^\]]+)\]", text):
        label = label.strip()
        if label == "oct":
            buttons.append(lambda v: int(format(v, "o")))
        elif label == "bksp":
            buttons.append(lambda v: v // 10)
        elif label.startswith("*"):
            buttons.append(lambda v, a=int(label[1:]): v * a)
        elif label.startswith("/"):
            buttons.append(lambda v, a=int(label[1:]): v // a)
        elif "->" in label:
            a, b = (s.strip() for s in label.split("->"))
            buttons.append(lambda v, a=a, b=b: int(str(v).replace(a, b)))
        else:
            # append; a displayed 0 is replaced (int() drops the leading zero)
            buttons.append(lambda v, a=label: int(str(v) + a))
    return buttons


def part1(buttons, presses=3):
    seen = frontier = {0}
    for _ in range(presses):
        frontier = {b(v) for v in frontier for b in buttons}
        seen = seen | frontier
    return sum(seen)


def part2(buttons):
    seen, stack = {0}, [0]
    while stack:
        v = stack.pop()
        for b in buttons:
            w = b(v)
            if w > LIMIT:  # safety feature: the button does nothing
                continue
            if w not in seen:
                seen.add(w)
                stack.append(w)
    return sum(seen)


if __name__ == "__main__":
    arg = sys.argv[1]
    text = open(arg).read() if os.path.exists(arg) else arg
    buttons = parse(text)
    print("Part 1:", part1(buttons))
    print("Part 2:", part2(buttons))