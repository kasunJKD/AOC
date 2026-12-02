package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:slice"

Entry :: struct {
    number: int,
    count:  int,
}

solution_one :: proc(numbers: ^[dynamic]int) {
    m := make(map[int]int)
    defer delete(m)

    for number in numbers^ {
        m[number] += 1
    }

    first, second, third: Entry

    for k, v in m {
        entry := Entry{k, v}

        if v > first.count {
            third = second
            second = first
            first = entry
        } else if v > second.count {
            third = second
            second = entry
        } else if v > third.count {
            third = entry
        }
    }

  fmt.println(cast(u32)first.number * cast(u32)second.number * cast(u32)third.number)
    fmt.println(second)
    fmt.println(third)
}

solution_two :: proc(numbers: ^[dynamic]int) {
    m := make(map[int]int)
    defer delete(m)

    for number in numbers^ {
        m[number] += 1
    }

    first  := Entry{0, max(int)}
    second := Entry{0, max(int)}
    third  := Entry{0, max(int)}

    for k, v in m {
        entry := Entry{k, v}

        if v < first.count {
            third = second
            second = first
            first = entry
        } else if v < second.count {
            third = second
            second = entry
        } else if v < third.count {
            third = entry
        }
    }

  fmt.println(cast(u32)first.number * cast(u32)second.number * cast(u32)third.number)
    fmt.println(second)
    fmt.println(third)
}

main :: proc() {
    filepath := "input.txt"

    data, err := os.read_entire_file_from_path(filepath, context.allocator)
    if err != nil {
        fmt.eprintln("Failed to read file:", filepath)
        return
    }

    defer delete(data, context.allocator)

    numbers := make([dynamic]int)
    defer delete(numbers)

    lines := strings.split_lines(string(data))
    defer delete(lines)

    for line in lines {
        value, valid := strconv.parse_int(strings.trim_space(line))

        if valid {
          append(&numbers, cast(int)value)
        }
    }

    slice.sort(numbers[:]);

    solution_two(&numbers);
}


