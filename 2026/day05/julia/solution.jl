function step(v::Int, t::String)
    if t == "oct"
        return tryparse(Int, string(v, base=8))
    elseif t == "bksp"
        return v ÷ 10
    elseif occursin("->", t)
        a, b = split(t, "->")
        return tryparse(Int, replace(string(v), String(a) => String(b)))
    elseif t[1] == '*'
        return v * parse(Int, t[2:end])
    elseif t[1] == '/'
        return v ÷ parse(Int, t[2:end])
    else
        a = parse(Int, t)
        return v == 0 ? a : tryparse(Int, string(v) * t)
    end
end

function solve1(toks)
    seen = Set{Int}([0])
    front = Set{Int}([0])
    for _ in 1:3
        nf = Set{Int}()
        for v in front, t in toks
            r = step(v, t)
            r === nothing && continue
            if !(r in seen)
                push!(seen, r)
                push!(nf, r)
            end
        end
        front = nf
    end
    return sum(seen)
end

function solve2(toks)
    seen = Set{Int}([0])
    stack = Int[0]
    while !isempty(stack)
        v = pop!(stack)
        for t in toks
            r = step(v, t)
            r === nothing && continue
            r > 9999 && continue
            if !(r in seen)
                push!(seen, r)
                push!(stack, r)
            end
        end
    end
    return sum(seen)
end

function main()
    s = read(stdin, String)
    toks = String[m.captures[1] for m in eachmatch(r"\[([^\]]*)\]", s)]
    println(solve1(toks))
    println(solve2(toks))
end

main()
