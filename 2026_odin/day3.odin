package main

import "core:fmt"
import "core:os"
import "core:strings"

vec2 :: struct {y, x: int}

solution_one::proc(vec_array: ^[dynamic][dynamic]string) {
	counter := 0
	curr_pos: vec2 = {0, 0}
	next_pos: vec2 = {0, 0}
	next_dist := 0

	for y in 0..<len(vec_array) {
		for x in 0..<len(vec_array[y]) {
			if vec_array[y][x] == "#" {
				curr_pos = {y, x}
				curr := x

				for next_x := x+1 ;next_x < len(vec_array[y]); next_x+=1 {
					if next_x != len(vec_array[y]) && vec_array[y][next_x] == "#" {
						next_pos = {y, next_x}
						next_dist = next_x - curr

						if curr_pos.y + next_dist < len(vec_array) {
							if vec_array[curr_pos.y+next_dist][curr_pos.x] == "#" &&
								vec_array[next_pos.y+next_dist][next_pos.x] == "#" {
								counter+=1
							}
						}
					}

				}
			}
		}
	}

	fmt.println(counter)
}

solution_two::proc(vec_array: ^[dynamic][dynamic]string) {
	counter := 0
	sq_one:   vec2 = {0, 0}
	sq_two:   vec2 = {0, 0}
	sq_three: vec2 = {0, 0}
	sq_four:  vec2 = {0, 0}

	for y in 0..<len(vec_array) {
		for x in 0..<len(vec_array[y]) {
			if vec_array[y][x] != "#" {
				continue
			}

			point_one := vec2{y, x}


			for ny in 0..<len(vec_array) {
				for nx in 0..<len(vec_array[ny]) {
					if vec_array[ny][nx] != "#" {
						continue
					}

					if nx == x && ny == y {
						continue
					}

					point_two := vec2{ny, nx}

					dx := point_two.x - point_one.x
					dy := point_two.y - point_one.y

					point_three := vec2 {
						x = point_one.x - dy,
						y = point_one.y + dx,
					}

					point_four := vec2 {
						x = point_two.x - dy,
						y = point_two.y + dx,
					}

					if point_three.y < len(vec_array) && point_three.y >= 0 {
						if point_three.x < len(vec_array[point_three.y]) && point_three.x >= 0 {
							if point_four.y < len(vec_array) && point_four.y >= 0 {
								if point_four.x < len(vec_array[point_four.y]) && point_four.x >= 0 {
										if vec_array[point_three.y][point_three.x] == "#" && vec_array[point_four.y][point_four.x] == "#" {
											counter+=1
										}
								}
							}
						}
					}

				}
			}		
		}
	}

	fmt.println(counter/4)
}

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
	
	values := make([dynamic][dynamic]string)

	defer {
		for row in values {
			delete(row)
		}

		delete(values)
	}

	for line in lines {
		row := make([dynamic]string)

		if len(line) != 0 {
			for i in 0..<len(line) {
				character := line[i:i+1]
				append(&row, character)
			}

			append(&values, row)
		}

	}

	//solution_one(&values)
	solution_two(&values)
}
