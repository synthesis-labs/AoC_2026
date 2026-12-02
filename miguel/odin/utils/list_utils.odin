package utils

occurences :: proc(list: []$T, $K: typeid) -> map[K]int {
	groups: map[K]int
	for value in list {
		key, val, inserted_now, _ := map_entry(&groups, value)

		if inserted_now {
			_, _, _ = map_upsert(&groups, value, 1)
		} else {
			new_val := val^ + 1
			_, _, _ = map_upsert(&groups, value, new_val)
		}
	}
	return groups
}