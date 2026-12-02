#+feature dynamic-literals
package year2026

import "../utils"
import "core:fmt"
import "core:math"
import "core:slice"
import "core:strings"

solve_day2 :: proc() -> (part1: int, part2: int) {
	input := utils.get_input(2026, 2)
	instructions, _ := strings.split(input, "")

	result_p1 := solve_part1(instructions)
	result_p2 := solve_part2(instructions)

	return result_p1, result_p2
}

@(private = "file")
waypoints_map := map[string]int {
	"r" = 6,
	"o" = 1,
	"y" = 2,
	"g" = 3,
	"b" = 4,
	"v" = 5,
}

@(private = "file")
solve_part2 :: proc(instructions: []string) -> int {
	waypoints := []string{"r", "o", "y", "g", "b", "v"}
	start_index, found := slice.linear_search(waypoints, "r")

	index := start_index
	move: int

	slice.sort_by(instructions, sort_waypoints)
	for instruct in instructions {
		next_index, nfound := slice.linear_search(waypoints, instruct)

		if (index > next_index) {
			move += (len(waypoints) - index) + next_index
		} else if index == next_index {
			move += len(waypoints)
		} else {
			move += next_index - index
		}

		index = next_index

	}
	return move
}


@(private = "file")
sort_waypoints :: proc(a, b: string) -> bool {
	_, a_val, _, _ := map_entry(&waypoints_map, a)
	_, b_val, _, _ := map_entry(&waypoints_map, b)
	return a_val^ > b_val^
}

@(private = "file")
solve_part1 :: proc(instructions: []string) -> int {
	waypoints := []string{"r", "o", "y", "g", "b", "v"}
	start_index, found := slice.linear_search(waypoints, "r")

	index := start_index
	move: int

	for instruct in instructions {
		next_index, nfound := slice.linear_search(waypoints, instruct)

		if (index > next_index) {
			move += (len(waypoints) - index) + next_index
		} else if index == next_index {
			move += len(waypoints)
		} else {
			move += next_index - index
		}

		index = next_index

	}
	return move
}
