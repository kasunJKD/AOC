package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    filepath := "input.txt"

    data, err := os.read_entire_file_from_path(
        filepath, context.allocator,
    )

    if err != nil {
        fmt.eprintln("Failed to read file:", filepath)
        return
    }

    defer delete(data, context.allocator)

    program := strings.trim_space(string(data))

    waypoints := "roygbv"

    total_distance := 0
    index_p := 0
    index_robot := 0

    for index_p < len(program) {
        // Move to the next waypoint
        index_robot += 1
        total_distance += 1

        // Wrap around
        if index_robot == len(waypoints) {
            index_robot = 0
        }

        // Check if the instruction is completed
        if program[index_p] == waypoints[index_robot] {
            index_p += 1
        }
    }

    fmt.println(total_distance)
}
