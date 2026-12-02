function solve(s::String)
    idx = Int[]
    for ch in s
        k = findfirst(==(ch), "roygbv")
        k === nothing || push!(idx, k - 1)
    end
    # part 1
    p = 0
    total1 = 0
    for c in idx
        d = mod(c - p, 6)
        d == 0 && (d = 6)
        total1 += d
        p = c
    end
    # part 2
    cnt = zeros(Int, 6)
    for c in idx
        cnt[c+1] += 1
    end
    p = 0
    total2 = 0
    for _ in 1:length(idx)
        for d in 6:-1:1
            c = mod(p + d, 6)
            if cnt[c+1] > 0
                cnt[c+1] -= 1
                total2 += d
                p = c
                break
            end
        end
    end
    return total1, total2
end

function main()
    s = read(stdin, String)
    a, b = solve(s)
    println(a)
    println(b)
end

main()
