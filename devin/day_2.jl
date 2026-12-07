module FulminatingFarmland

using BenchmarkTools

function read_input(filename::String)
    waypoints = Vector{UInt8}()
    open(filename, "r") do f
        while !eof(f)
            wp = read(f, Char)
            if wp == '\n'
                break
            end
            push!(waypoints, wp_index[wp])
        end
    end

    return waypoints
end

const distances = [
    [6, 1, 2, 3, 4, 5],
    [5, 6, 1, 2, 3, 4],
    [4, 5, 6, 1, 2, 3],
    [3, 4, 5, 6, 1, 2],
    [2, 3, 4, 5, 6, 1],
    [1, 2, 3, 4, 5, 6]
]

const wp_index = Dict{Char,UInt8}([('r', 1), ('o', 2), ('y', 3), ('g', 4), ('b', 5), ('v', 6)])

function part1(input::Vector{UInt8})
    input = read_input("input/day2.txt")
    sum = 0
    current = 1

    for next in input
        dist = distances[current][next]
        sum += dist
        current = next
    end

    return sum
end

function count_waypoints(input::Vector{UInt8})
    counts = zeros(Int, 6)
    for wp in input
        counts[wp] += 1
    end
    return counts
end

const optimal_order = [1, 6, 5, 4, 3, 2]

function part2(input::Vector{UInt8})
    wp_counts = count_waypoints(input)
    previous_wp = 1
    sum = 0
    for i in optimal_order
        wp_count = wp_counts[i]
        if wp_count == 0
            continue
        end
        transistion_dist = distances[previous_wp][i]
        sum += transistion_dist + (wp_count - 1) * distances[i][i]
        previous_wp = i
    end
    return sum
end

function main(ARGS)
    input = read_input("input/day2.txt")
    if length(ARGS) >= 1 && ARGS[1] == "part2"
        sum = part2(input)
        println("$sum")
    else
        sum = part1(input)
        println("$sum")
    end
end

main(ARGS)

end