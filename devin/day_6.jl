module ObscuredAirfield

function parse_input(filename::String, n::Int64)::Vector{Vector{Int64}}
    wiring = [Int64[] for _ in 1:n] 
    open(filename, "r") do f 
        while !eof(f)
            line = readline(f)
            lhs, rest = split(line, '-')
            lhs = parse(Int64, lhs)
            for rhs in [parse(Int64, x) for x in split(rest, ',')]
                add_edge(wiring, lhs, rhs)
            end
        end
    end
    return wiring
end

function add_edge(graph::Vector{Vector{Int64}}, u::Int64, v::Int64)
    push!(graph[u], v)
    push!(graph[v], u)
end

function get_side(start::Int64, excl::Int64, wiring::Vector{Vector{Int64}}, n::Int64)
    edge = Int64[]
    push!(edge, start)
    while length(edge) <= n
        for conn in wiring[last(edge)]
            if conn != excl && length(wiring[conn]) <= 3
                push!(edge, conn)
                excl = edge[end-1]
                break
            end
        end
    end
    return edge
end

function get_layer(start::Int64, previous::Vector, wiring::Vector{Vector{Int64}}, length::Int64)
    layer = Int64[]
    push!(layer, start)
    for i=2:length
        conns = wiring[last(layer)]
        conn = nothing
        for conn in conns
            if conn == previous[i-1]
                continue
            end
            if conn in wiring[previous[i]]
                push!(layer, conn)
                break
            end
        end
    end
    return layer
end

function untangle(wiring::Vector{Vector{Int64}}, n::Int64)
    # incrementally building the grid starting at any corner (2 connections)
    # find both edges attached to the corner and then get each layer using
    # the adjacent points as constraints (and points already traversed)

    airport = [Vector{Union{Missing, Int64}}(missing, n) for _ in 1:n]
    corner = findfirst(x -> length(x) == 2, wiring)
    airport[1][1] = corner
    edge1 = get_side(wiring[corner][1], corner, wiring, n-1)
    airport[1] = [airport[1][1]; edge1]
    edge2 = get_side(wiring[corner][2], corner, wiring, n-1)
    last_edge=airport[1]
    for i=2:n
        start = edge2[i-1]
        last_edge = get_layer(start, last_edge, wiring, n)
        airport[i] = last_edge
    end
    return Vector{Vector{Int64}}(airport)
end

function part1(wiring::Vector{Vector{Int64}}, n::Int64)
    airport = untangle(wiring, n)
    return airport[ceil(Int64, n/2)][ceil(Int64, n/2)]
end

function get_coordinates(id::Int64, map::Vector{Vector{Int64}})::Vector{Int64}
    n = length(map)
    for i=1:n, j=1:n
        if map[i][j] == id
            return [i, j]
        end
    end
    throw("id $id not found")
end

R90 = [0 -1; 1 0]

function grid_rotate(point::Vector{Int64}, n::Int64)
    offset = ceil(Int64, n/2)
    translate = point .- offset
    rotated = R90 * translate
    return rotated .+ offset
end


const reference = [1 => [47, 30], 2 => [29, 59], 3 => [56, 35]]

function get_ordered(points::Vector{Pair{Int64, Vector{Int64}}})
    x = [ x.first for x in sort(points, by = x -> x.second[1]) ]
    y = [ x.first for x in sort(points, by = x -> x.second[2]) ]
    return [x; y]
end

function getOrientated(points::Vector{Pair{Int64, Vector{Int64}}}, n::Int64)
    # row order and column order of orientated points must match reference points
    ref_order = get_ordered(reference) 

    for _ in 1:2
        if all(ref_order .== get_ordered(points[1:end-1]))
            return points
        end
        for _ in 1:3
            points = [x.first => grid_rotate(x.second, n) for x in points]
            if all(ref_order .== get_ordered(points[1:end-1]))
                return points
            end
        end
        points = map( x -> x.first => [x.second[2], x.second[1]], points)
    end
    throw("no valid orientation")
end

function find_bounding_points(u::Vector{Int64}, points::Vector{Vector{Int64}})
    # only need bottom 2 points defining the source translation
    x = argmin(p -> u[1] - p.second[1], [i => p for (i, p) in enumerate(points) if u[1] >= p[1]])
    y = argmin(p -> u[2] - p.second[2], [i => p for (i, p) in enumerate(points) if u[2] >= p[2]])
    return [x.first, y.first]
end

function part2(wiring::Vector{Vector{Int64}}, n::Int64)
    grid = untangle(wiring, n)
    
    points = [ x => get_coordinates(x, grid) for x in [1, 2, 3, 2026] ]
    orientated =  [ x.second for x in getOrientated(points, n) ]
    bounding_pts = find_bounding_points(orientated[end], orientated[1:end-1])

    offset = [
        orientated[4][1] - orientated[bounding_pts[1]][1];
        orientated[4][2] - orientated[bounding_pts[2]][2]
        ]
    
    translated = [reference[bounding_pts[1]].second[1], reference[bounding_pts[2]].second[2]] .+ offset
    return translated
end


function main(ARGS)
    edges = parse_input("input/day6.txt", 2026)
    sum = 0
    for e in edges
        if e != []
            sum += 1
        end
    end
    n = Int64(sqrt(sum))
    if length(ARGS) > 0 && ARGS[1] == "part2"
        result = part2(edges, n)
        println(result)
    else
        result = part1(edges, n)
        println(result)
    end
end

main(ARGS)

end