module PerilousPier

function check_instruction_len(barcode::String, i::Int64)
    candidate_instruction = Vector{Union{Nothing,Char}}(nothing, i)
    for (idx, c) in enumerate(barcode)
        if c === '?'
            continue
        end
        for j in range(idx, 1, step=(-i))
            if barcode[j] != c && barcode[j] !== '?'
                return false
            end
            if j <= i
                candidate_instruction[j] = c
            end
        end
    end
    return true
end

function min_instructions(barcode::String)
    for i=1:length(barcode)
        if check_instruction_len(barcode, i)
            return i
        end
    end
    throw("this should have matched")
end

function part1(barcodes::Vector{String})
    return min_instructions.(barcodes) |> sum
end

function part2(barcodes::Vector{String})
    return reduce(*, barcodes) |> min_instructions
end

function main(ARGS)
    barcodes = readlines("input/day4.txt")
    if length(ARGS) > 0 && ARGS[1] == "part2"
        result = part2(barcodes)
        println(result)
    else
        result = part1(barcodes)
        println(result)
    end
end

main(ARGS)

end