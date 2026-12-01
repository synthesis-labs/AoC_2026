package year2026

import "core:math"
import "core:slice"
import "core:strconv"
import "core:strings" 



solve :: proc() -> (part1:int, part2:int) {
	input := get_input("day1")
	vals, _ := strings.split(input, "\n")

	res_arr := make([dynamic]int, len(vals), len(vals))
	groups: map[int]int
	for i in vals {
		value, ok := strconv.parse_int(i)
		key, val, inserted_now, _ := map_entry(&groups, value)

		if inserted_now {
			_, _, _ = map_upsert(&groups, value, 1)
		} else {
			new_val := val^ + 1
			_, _, _ = map_upsert(&groups, value, new_val)
		}
	}

	entries, _ := slice.map_entries(groups, context.temp_allocator)
	slice.sort_by(entries, proc(a, b: slice.Map_Entry(int, int)) -> bool {
		return a.value > b.value
	})

	values := map_slice(entries, proc(input: slice.Map_Entry(int, int)) -> int {return input.key})
	result_p1 := math.prod(values[0:3])
	result_p2 := math.prod(values[len(entries) - 3:])

	return result_p1, result_p2
}

@(private="file")
map_slice :: proc(input: []$T, f: proc(_: T) -> $U, allocator := context.allocator) -> []U {
	result := make([]U, len(input), allocator)
	for item, i in input {
		result[i] = f(item)
	}
	return result
}
