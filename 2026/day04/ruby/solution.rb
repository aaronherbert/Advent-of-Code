def min_period(s)
  b = s.bytes
  n = b.size
  q = 63
  (1..n).each do |p|
    arr = Array.new(p, 0)
    ok = true
    i = 0
    r = 0
    while i < n
      c = b[i]
      if c != q
        a = arr[r]
        if a == 0
          arr[r] = c
        elsif a != c
          ok = false
          break
        end
      end
      i += 1
      r += 1
      r = 0 if r == p
    end
    return p if ok
  end
  n
end

lines = $stdin.read.split.reject(&:empty?)
puts lines.sum { |l| min_period(l) }
puts min_period(lines.join)
