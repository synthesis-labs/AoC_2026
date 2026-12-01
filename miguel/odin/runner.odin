package main

import "core:fmt" 
import "year2026"


main :: proc() {
	part1, part2 := year2026.solve_day1()
	
	fmt.println("Results: ")
	fmt.println(part1)
	fmt.println(part2)
}
