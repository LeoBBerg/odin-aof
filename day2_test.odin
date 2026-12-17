package main

import "core:testing"

@(test)
test_robot_distance :: proc(t: ^testing.T) {
	distance, ok := robot_distance("obbvb")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, distance, 16)

	distance, ok = robot_distance("roygbv")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, distance, 11)

	distance, ok = robot_distance("vbgyor")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, distance, 30)

	distance, ok = robot_distance("vvvvvv")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, distance, 35)

	_, ok = robot_distance("x")
	testing.expect_value(t, ok, false)
}

@(test)
test_string_to_waypoint_converter :: proc(t: ^testing.T) {
	path, ok := string_to_waypoint_converter("obbvb")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, path, "vbbbo")
	dist, dist_ok := robot_distance(path)
	testing.expect_value(t, dist_ok, true)
	testing.expect_value(t, dist, 25)
	delete(path)

	path, ok = string_to_waypoint_converter("roygbv")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, path, "rvbgyo")
	dist, dist_ok = robot_distance(path)
	testing.expect_value(t, dist_ok, true)
	testing.expect_value(t, dist, 31)
	delete(path)

	path, ok = string_to_waypoint_converter("vbgyor")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, path, "rvbgyo")
	dist, dist_ok = robot_distance(path)
	testing.expect_value(t, dist_ok, true)
	testing.expect_value(t, dist, 31)
	delete(path)

	path, ok = string_to_waypoint_converter("vvvvvv")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, path, "vvvvvv")
	dist, dist_ok = robot_distance(path)
	testing.expect_value(t, dist_ok, true)
	testing.expect_value(t, dist, 35)
	delete(path)

	path, ok = string_to_waypoint_converter("")
	testing.expect_value(t, ok, true)
	testing.expect_value(t, path, "")
	dist, dist_ok = robot_distance(path)
	testing.expect_value(t, dist_ok, true)
	testing.expect_value(t, dist, 0)
	delete(path)

	_, ok = string_to_waypoint_converter("x")
	testing.expect_value(t, ok, false)
}
