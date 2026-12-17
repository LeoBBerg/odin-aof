package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:sort"

Histogram_Entry :: struct {
    value:  int,
    amount: int,
}

compare_histogram_entries :: proc(a, b: Histogram_Entry) -> int {
    if a.amount > b.amount {
        return 1
    }
    if a.amount < b.amount {
        return -1
    }
    if a.value < b.value {
        return 1
    }
    if a.value > b.value {
        return -1
    }
    return 0
}

day1 :: proc(filepath:string) {
    data, err := os.read_entire_file(filepath, context.allocator)
    if err != nil {
        fmt.eprintln("Could not read file:", filepath, err)
        return 
    }
    defer delete(data, context.allocator)

    it := string(data)
    histogram := make(map[int]int, context.allocator)
    defer delete(histogram)

    for line_value in strings.split_lines_iterator(&it) {
        trimmed_line := strings.trim_space(line_value)
        if trimmed_line == "" {
            continue
        }

        line_nbr, ok := strconv.parse_int(trimmed_line)
        if !ok {
            fmt.eprintln("Invalid integer:", trimmed_line)
            return
        }
        histogram[line_nbr] += 1
    }

    entries := make([dynamic]Histogram_Entry, context.allocator)
    defer delete(entries)
    for nbr, amount in histogram {
        append(&entries, Histogram_Entry{nbr, amount})
    }

    if len(entries) < 3 {
        fmt.eprintln("Need at least three distinct input values to calculate the product.")
        return
    }

    sort.bubble_sort_proc(entries[:], compare_histogram_entries)
    product := entries[0].value * entries[1].value * entries[2].value
    fmt.println("Top three values by frequency:")
    for i := 0; i < 3; i += 1 {
        fmt.println(entries[i].value, " (", entries[i].amount, " occurrences)")
    }
    fmt.println("Product:", product)
}