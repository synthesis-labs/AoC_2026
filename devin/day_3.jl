module FoggyForest

function read_input(filename::String, n::Int64)
    forest_map = Matrix{Bool}(undef, n, n)
    open(filename, "r") do f
        for i=1:n
            for j=1:n
                wp = read(f, Char)
                forest_map[i, j] = wp == '#'
            end
            wp = read(f, Char)
            if wp != '\n'
                return throw("input incorrect size")
            end
        end
    end
    return forest_map
end

function count_squares(forest_map::Matrix{Bool}, n::Int64, with_rotation::Bool)
    sum = 0
    for i=1:n, j=1:n
        forest_map[i, j] || continue
        for m in 1:min(n-i, n-j)
            check_grid(forest_map, i, j, m, 0) && (sum += 1)
            with_rotation || continue
            for r in 1:min(j-1, n-m-i)
                if check_grid(forest_map, i, j, m, r)
                    sum += 1
                end
            end
        end
    end
    return sum
end

function check_grid(forest_map::Matrix{Bool}, i::Int64, j::Int64, n::Int64, r::Int64)
    forest_map[i+n, j-r] || return false
    forest_map[i+r, j+n] || return false
    forest_map[i+n+r, j+n-r] || return false
    return true
end

function main(ARGS)
    with_rotation = false
    n = 141
    for arg in ARGS
        if arg == "part2"
            with_rotation = true
        end
        n = begin
            x = tryparse(Int64, arg)
            x !== nothing ? x : n
        end
    end
    forest_map = read_input("input/day3.txt", n)
    result = count_squares(forest_map, n, with_rotation)
    println(result)
end

main(ARGS)

end