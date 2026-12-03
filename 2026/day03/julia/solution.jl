function solve(g::Matrix{Bool}, W::Int, H::Int)
    p1 = 0
    p2 = 0
    for a in 1:max(W, H), b in 0:max(W, H)
        (a + b > H - 1 || a + b > W - 1 + b) && continue
        xlo = b
        xhi = W - 1 - a
        ylo = 0
        yhi = H - 1 - a - b
        (xhi < xlo || yhi < ylo) && continue
        c = 0
        for py in ylo:yhi, px in xlo:xhi
            if g[px+1, py+1] && g[px+a+1, py+b+1] && g[px+a-b+1, py+a+b+1] && g[px-b+1, py+a+1]
                c += 1
            end
        end
        p2 += c
        if b == 0
            p1 += c
        end
    end
    return p1, p2
end

function main()
    lines = filter(!isempty, strip.(split(read(stdin, String), '\n')))
    H = length(lines)
    W = maximum(length, lines)
    g = falses(W, H)
    for (y, l) in enumerate(lines)
        for (x, ch) in enumerate(l)
            g[x, y] = ch == '#'
        end
    end
    gm = Matrix{Bool}(g)
    p1, p2 = solve(gm, W, H)
    println(p1)
    println(p2)
end

main()
