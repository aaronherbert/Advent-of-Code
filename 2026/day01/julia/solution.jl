function main()
    d = Dict{Int,Int}()
    for tok in split(read(stdin, String))
        v = parse(Int, tok)
        d[v] = get(d, v, 0) + 1
    end
    items = sort!(collect(d), by = p -> (p.second, p.first))
    p2 = items[1].first * items[2].first * items[3].first
    n = length(items)
    p1 = items[n].first * items[n-1].first * items[n-2].first
    println(p1)
    println(p2)
end
main()
