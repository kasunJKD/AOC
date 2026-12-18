package main

import "core:fmt"
import "core:os"
import "core:strings"

main::proc() {
	filepath := "input.txt"

    data, err := os.read_entire_file_from_path(
        filepath, context.allocator,
    )

    if err != nil {
        fmt.eprintln("Failed to read file:", filepath)
        return
    }

    defer delete(data, context.allocator)

    lines := strings.split_lines(string(data))
    defer delete(lines)

	pattern := "roygbv"

	for line in lines {
		arr := strings.split(line, "")

		fmt.println(arr)
	}
}
