module RhythmicFactory

function parse_input(filename::String)
    button_fns = Function[]
    open(filename, "r") do f
        button = Char[]
        while !eof(f)
            symbol = read(f, Char)
            if symbol == '['
                button = readuntil(f, ']')
                push!(button_fns, get_button_fn(button))
            end
        end
    end
    return button_fns
end

function get_button_fn(button::String)::Function
    length(button) == 0 && raise("empty button")
    if isnumeric(button[1])
        d = parse(Int64, button[1])
        if length(button) == 1
            return x -> x == 0 ? d : parse(UInt64, join(append!(reverse(digits(Int64, x)), d)))
        end
        if join(button[2:3]) == "->"
            d2 = parse(Int64, button[4])
            return x -> parse(UInt64, join(reverse(replace(digits(Int64, x), d => d2))))
        end
    end
    if button[1] == '*'
        b = parse(UInt64, join(button[2:end]))
        return x -> x * b
    end
    if button[1] == '/'
        b = parse(UInt64, join(button[2:end]))
        return x -> floor(UInt64, x / b)
    end
    if button == "oct"
        return x -> parse(UInt64, string(x, base=8))
    end
    if button == "bksp"
        return x -> x == 0 ? 0 : begin
            d = digits(Int64, x)
            length(d) == 1 ? 0 : parse(UInt64, join(reverse(d)[1:(end-1)]))
        end
    end
    raise("invalid button $button")
end

function part1(buttons::Vector{Function})
    num_set = Set{UInt64}()
    n = length(buttons)
    for i = 1:n
        disp = buttons[i](0)
        push!(num_set, disp)
    end
    for i = 1:n, j = 1:n
        disp = 0 |> buttons[i] |> buttons[j]
        push!(num_set, disp)
    end
    for i = 1:n, j = 1:n, k = 1:n
        disp = 0 |> buttons[i] |> buttons[j] |> buttons[k]
        push!(num_set, disp)
    end
    return sum(num_set)
end



function part2(buttons::Vector{Function})
    nodes = Set{UInt64}([0])
    searched = Set{UInt64}()

    while true
        if length(nodes) == 0
            break
        end
        node = pop!(nodes)

        for fn in buttons
            disp = fn(node)
            if disp in searched || disp > 9999
                continue
            end
            push!(nodes, disp)
        end
        push!(searched, node)
    end

    return sum(searched)
end

function main(ARGS)
    buttons = parse_input("input/day5.txt")
    if length(ARGS) > 0 && ARGS[1] == "part2"
        result = part2(buttons)
        println(result)
    else
        result = part1(buttons)
        println(result)
    end
end

main(ARGS)

end