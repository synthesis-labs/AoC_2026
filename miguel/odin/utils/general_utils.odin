package utils

import "core:strconv"

to_int :: proc(val: string) -> int {
	return strconv.parse_int(val) or_else 0 // TODO: this of better option
}
