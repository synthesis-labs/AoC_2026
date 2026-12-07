module DustyShed

function read_input(filename::String)
    return [parse(UInt16, id) for id in readlines(filename)]
end

function count_items(l::Vector{UInt16})

    freq = Dict{UInt16,UInt8}()

    for i in l
        if haskey(freq, i)
            freq[i] += 1
        else
            freq[i] = 1
        end
    end

    return freq
end

struct InventoryItem
    id::UInt16
    c::UInt8
end

function get_top_x(counts::Dict{UInt16,UInt8}, n::Int64, lowest::Bool)

    starting = 0
    if lowest
        starting = 255
    end

    top_n = Vector{InventoryItem}([InventoryItem(0, starting)])

    for (id, c) in counts
        for (pos, x) in enumerate(top_n)
            if pos > n
                break
            end

            if (lowest && c < x.c) || c > x.c
                insert!(top_n, pos, InventoryItem(id, c))
                break
            end
        end
    end
    resize!(top_n, n)
    return top_n
end

function multiply_ids(items::Vector{InventoryItem})
    s = 1
    for i in items
        s *= i.id
    end

    return s
end

function main(ARGS)
    lowest = false
    if length(ARGS) > 0 && ARGS[1] == "part2"
        lowest = true
    end
    input = read_input("input/day1.txt")
    counts = count_items(input)
    top_2 = get_top_x(counts, 3, lowest)
    result = multiply_ids(top_2)
    println("$result")
end

main(ARGS)

end