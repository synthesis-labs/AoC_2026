package year2026

import "../utils"
import "core:math"
import "core:slice"
import "core:strings"

solve_day1 :: proc() -> (part1: int, part2: int) {
	input := utils.get_input(2026, 1)

	vals := slice.mapper(strings.split(input, "\n") or_else []string{}, utils.to_int)
	groups := utils.occurences(vals, int)

	entries, _ := slice.map_entries(groups, context.temp_allocator)
	slice.sort_by(entries, proc(a, b: slice.Map_Entry(int, int)) -> bool {
		return a.value > b.value
	})
	values, _ := slice.mapper(
		entries,
		proc(input: slice.Map_Entry(int, int)) -> int {return input.key},
	)

	result_p1 := math.prod(values[0:3])
	result_p2 := math.prod(values[len(entries) - 3:])

	return result_p1, result_p2
}
