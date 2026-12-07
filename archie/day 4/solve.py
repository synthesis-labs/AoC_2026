import sys


def min_instructions(barcode: str) -> int:
    """Shortest instruction list that reproduces every known colour in the barcode."""
    n = len(barcode)
    for length in range(1, n + 1):
        # Position i is printed by instruction i % length, so every position
        # sharing a slot must agree on its known colour ('?' matches anything).
        slots = [None] * length
        for i, colour in enumerate(barcode):
            if colour == "?":
                continue
            slot = i % length
            if slots[slot] is None:
                slots[slot] = colour
            elif slots[slot] != colour:
                break  # clash: this length cannot work
        else:
            return length  # no clash found
    return n


def part1(lines: list[str]) -> int:
    """Each line is its own barcode; add up the shortest lengths."""
    return sum(min_instructions(line) for line in lines)


def part2(lines: list[str]) -> int:
    """All lines joined together form one giant barcode."""
    return min_instructions("".join(lines))


def main() -> None:
    with open(sys.argv[1]) as f:
        lines = [line.strip() for line in f if line.strip()]
    print("Part 1:", part1(lines))
    print("Part 2:", part2(lines))


if __name__ == "__main__":
    main()