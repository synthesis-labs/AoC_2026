package utils

import "base:runtime"
import "core:fmt"
import "core:os"
import "core:strings"
import "vendor:curl"

get_input :: proc(year: int, day: int) -> string {
	file_path := fmt.tprintf("./year%i/input/day%i.txt", year, day)
	data, err := os.read_entire_file_from_path(file_path, context.allocator)
	if err == .Not_Exist {
		data = download_input(year, day)
		if len(data) == 0 {
			return ""
		}
		_ = os.write_entire_file_from_bytes(file_path, data)
	}

	defer delete(data)

	str, _ := strings.clone_from_bytes(data, context.allocator)
	return strings.trim( str, "\n")
}

@(private = "file")
write_callback :: proc "c" (ptr: rawptr, size: uint, nmemb: uint, userdata: rawptr) -> uint {
	context = runtime.default_context()

	total_size := size * nmemb
	builder := cast(^strings.Builder)userdata
	data := string(([^]u8)(ptr)[:total_size])
	strings.write_string(builder, data)
	return total_size
}

@(private = "file")
download_input :: proc(year: int, day: int) -> []byte {
	curl.global_init(curl.GLOBAL_ALL)
	defer curl.global_cleanup()

	handle := curl.easy_init()
	if handle == nil {
		fmt.println("Failed to initialize curl")
		return []byte{}
	}
	defer curl.easy_cleanup(handle)

	resp_body: strings.Builder
	strings.builder_init(&resp_body)
	defer strings.builder_destroy(&resp_body)


	url := fmt.tprintf("https://adventofcode.com/%i/day/%i/input", year, day)
	curl.easy_setopt(handle, .URL, strings.clone_to_cstring(url))
	curl.easy_setopt(handle, .WRITEFUNCTION, write_callback)
	curl.easy_setopt(handle, .WRITEDATA, &resp_body)
	curl.easy_setopt(
		handle,
		.COOKIE,
		cstring(
			"session=53616c7465645f5f64c48db7cb0a1a5c5929feddf732dd31ee114eb7e06cb36b0b5c33341c7b858542efc01d1b3863a51f82c222937c1ae3919e6061c0db14b0; ",
		),
	)

	res := curl.easy_perform(handle)
	if res != .E_OK {
		fmt.eprintln("Request failed:", curl.easy_strerror(res))
		return []byte{}
	}

	return resp_body.buf[:]
}
