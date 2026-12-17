package main

import "core:fmt"
import "core:os"
import "core:strings"

WAYPOINTS :: "roygbv"

day2 :: proc(filepath: string) {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		fmt.eprintln("Could not read file:", filepath, err)
		return
	}
	defer delete(data, context.allocator)

	program := strings.trim_space(string(data))
	distance, ok := robot_distance(program)
	if !ok {
		fmt.eprintln("Invalid waypoint program:", filepath)
		return
	}

	longest_path, path_ok := string_to_waypoint_converter(program)
	if !path_ok {
		fmt.eprintln("Invalid waypoint program:", filepath)
		return
	}
	defer delete(longest_path, context.allocator)

	longest_distance, _ := robot_distance(longest_path)
	fmt.println("Original distance:", distance)
	fmt.println("Longest distance:", longest_distance)
}

waypoint_index :: proc(ch: u8) -> int {
	waypoints := WAYPOINTS
	for i in 0..<len(waypoints) {
		if ch == waypoints[i] {
			return i
		}
	}
	return -1
}

// Reorders the waypoint letters in `program` to maximize total robot travel distance.
// Starting from 'r' (index 0), walking backward around "roygbv" ("rvbgyo") and grouping
// identical waypoints yields 6 steps per repeated waypoint and minimal loss between distinct ones.
string_to_waypoint_converter :: proc(program: string, allocator := context.allocator) -> (string, bool) {
	waypoints := WAYPOINTS
	counts: [len(WAYPOINTS)]int
	for i in 0..<len(program) {
		idx := waypoint_index(program[i])
		if idx < 0 {
			return "", false
		}
		counts[idx] += 1
	}

	if len(program) == 0 {
		return "", true
	}

	result := make([]u8, len(program), allocator)
	out := 0
	for step in 0..<len(waypoints) {
		idx := (len(waypoints) - step) % len(waypoints)
		ch := waypoints[idx]
		for _ in 0..<counts[idx] {
			result[out] = ch
			out += 1
		}
	}

	return string(result), true
}

robot_distance :: proc(program: string) -> (int, bool) {
	position := 0
	total_distance := 0

	for i in 0..<len(program) {
		next_position := waypoint_index(program[i])
		if next_position < 0 {
			return 0, false
		}

		steps := (next_position - position + len(WAYPOINTS)) % len(WAYPOINTS)
		if steps == 0 {
			steps = len(WAYPOINTS)
		}
		total_distance += steps
		position = next_position
	}

	return total_distance, true
}
