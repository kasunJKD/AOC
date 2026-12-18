package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"

// [A] append
// [*A] multi
// [/A] devide and round down
// [A->B] A replace by B
// [oct] digits of its octal
// [bksp] remove right most digit if non becomes 0

ButtonFunction :: enum {
	APPEND,
	MULTI,
	DEVIDE,
	REPLACE,
	OCT,
	BKSP,
}

Button :: struct {
	a: int,
	b: int,
	fn: ButtonFunction  
}

buttons: [9]Button = {}

//return Button[Buttons]
// create_button_array::proc(data: string) {
// 	for ch, i in data {
// 		@static func_start := false
// 		@static func_symbol := ""
// 		@static curr_button_index := 0

// 		if ch == ' ' {
// 			continue
// 		}

// 		if ch == '[' {
// 			func_start = true
// 			continue
// 		}

// 		if ch == ']' {
// 			func_start = false
// 			if curr_button_index < 5 {
// 				curr_button_index += 1
// 			}
// 			continue
// 		}

// 		if func_start {
// 			btn := &buttons[curr_button_index]
// 			if ch == '*' {
// 				btn.fn = ButtonFunction.MULTI
// 				btn.a  = int(data[i+1] - '0')
// 				btn.b  = 0
// 			} else if ch == '/' {
// 				btn.fn = ButtonFunction.DEVIDE
// 				btn.a  = int(data[i+1] - '0')
// 				btn.b  = 0
// 			}  else if ch == '-' {
// 				btn.fn = ButtonFunction.REPLACE
// 				btn.a  = int(data[i-1] - '0')
// 				btn.b  = int(data[i+2] - '0')
// 			} else if ch == 'o' {
// 				btn.fn = ButtonFunction.OCT
// 				btn.a = 0
// 				btn.b = 0
// 			} else if ch == 'b' {
// 				btn.fn = ButtonFunction.BKSP
// 				btn.a = 0
// 				btn.b = 0
// 			} else if data[i+1] == ']' && data[i-1] == '['{
// 				btn.fn = ButtonFunction.APPEND
// 				btn.a = int(data[i] - '0')
// 				btn.b = 0
// 			}
// 		}
// 	}
// }

parse_button :: proc(content: string) -> Button {
    btn: Button

    if content == "oct" {
        btn.fn = .OCT

    } else if content == "bksp" {
        btn.fn = .BKSP

    } else if content[0] == '*' {
        btn.fn = .MULTI
        btn.a, _ = strconv.parse_int(content[1:])

    } else if content[0] == '/' {
        btn.fn = .DEVIDE
        btn.a, _ = strconv.parse_int(content[1:])

    } else if strings.contains(content, "->") {
        btn.fn = .REPLACE
        btn.a = int(content[0] - '0')
        btn.b = int(content[3] - '0')

    } else {
        btn.fn = .APPEND
        btn.a, _ = strconv.parse_int(content)
    }

    return btn
}

create_button_array :: proc(data: string) {
    start := 0
    curr_button_index := 0

    for ch, i in data {
        if ch == '[' {
            start = i + 1
        }

        if ch == ']' {
            content := data[start:i]

            buttons[curr_button_index] = parse_button(content)

            curr_button_index += 1

            if curr_button_index == len(buttons) {
                break
            }
        }
    }
}

decimal_to_octal :: proc(value: int) -> int {
    number := value
    result := 0
    place := 1

    for number > 0 {
        remainder := number % 8

        result += remainder * place
        place *= 10

        number /= 8
    }

    return result
}

replace_digits :: proc(value, a, b: int) -> int {
    if value == 0 {
        return b if a == 0 else 0
    }

    number := value
    result := 0
    place := 1

    for number > 0 {
        digit := number % 10

        if digit == a {
            digit = b
        }

        result += digit * place

        place *= 10
        number /= 10
    }

    return result
}

append_number :: proc(value, a: int) -> int {
    multiplier := 10
    temp := a

    for temp >= 10 {
        multiplier *= 10
        temp /= 10
    }

    return value * multiplier + a
}

press_button::proc(num: int, button: Button) -> int {
	switch button.fn {
	case .APPEND:
		return append_number(num, button.a)
	case .MULTI:
		return num * button.a
	case .DEVIDE:
		return num / button.a
	case .REPLACE:
		return replace_digits(num, button.a, button.b)
	case .OCT:
		return decimal_to_octal(num)
	case .BKSP:
		return num / 10
	case:
		return 0
	}
}

// decode_button_array::proc() {
// 	fp := 0
// 	sp := 0
// 	tp := 0
// 	visited := make(map[int]bool)
// 	defer visited

// 	visited[0] = true

// 	for {
// 		// check index_counter can be reached
// 		// reached == true
// 		//    update total
		
// 		// update index counter by one 
// 	}
	
// }

solution_one::proc(
 value: int,
    depth: int,
    buttons: []Button,
    visited: ^map[int]bool,
) {
	if visited^[value] {
		return
	}

	visited^[value] = true

    for btn in buttons {
        next_value := press_button(value, btn)

		if next_value > 9999 {
            continue
        }

        solution_one(
            next_value,
            depth + 1,
            buttons,
            visited,
        )
    }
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

	create_button_array(string(data))

	visited := make(map[int]bool)
    defer delete(visited)

    solution_one(0, 0, buttons[:], &visited)

    sum := 0

    for value, _ in visited {
        sum += value
    }

    fmt.println("Unique numbers:", len(visited))
    fmt.println("Sum:", sum)

}
