package year2026

import "core:fmt"
import "core:os"
import "core:strings" 

@(private)
get_input :: proc(day: string) -> string {
	file_path := fmt.tprintf("./year2026/input/%s.txt", day)
	data, _ := os.read_entire_file_from_path(file_path, context.allocator)
    
	defer delete(data)

	str, _ := strings.clone_from_bytes(data, context.allocator)
	return str
}