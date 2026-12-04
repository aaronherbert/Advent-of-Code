function minperiod(s::Vector{UInt8}, buf::Vector{UInt8})
    n = length(s)
    for p in 1:n
        fill!(view(buf, 1:p), 0x00)
        ok = true
        r = 1
        @inbounds for i in 1:n
            c = s[i]
            if c != 0x3f
                b = buf[r]
                if b == 0x00
                    buf[r] = c
                elseif b != c
                    ok = false
                    break
                end
            end
            r += 1
            if r > p
                r = 1
            end
        end
        ok && return p
    end
    return n
end

function main()
    txt = read(stdin, String)
    lines = [codeunits(strip(l)) for l in split(txt, '\n') if !isempty(strip(l))]
    lines = [Vector{UInt8}(l) for l in lines]
    total = sum(length, lines)
    buf = zeros(UInt8, max(total, 1))
    p1 = 0
    for l in lines
        p1 += minperiod(l, buf)
    end
    all = Vector{UInt8}()
    for l in lines
        append!(all, l)
    end
    p2 = minperiod(all, buf)
    println(p1)
    println(p2)
end

main()
