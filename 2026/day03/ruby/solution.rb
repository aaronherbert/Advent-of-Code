g = $stdin.read.split("\n").map(&:strip).reject(&:empty?)
h = g.size
w = g[0].size
t = Array.new(h) { |y| Array.new(w) { |x| g[y][x] == '#' } }
pts = []
h.times { |y| w.times { |x| pts << [x, y] if t[y][x] } }
n = pts.size
c1 = 0
c2 = 0
n.times do |i|
  x1, y1 = pts[i]
  (i + 1).upto(n - 1) do |j|
    x2, y2 = pts[j]
    dx = x2 - x1
    dy = y2 - y1
    next if (dx - dy).odd?
    sx = x1 + x2
    sy = y1 + y2
    ax = (sx - dy) / 2
    ay = (sy + dx) / 2
    next if ax < 0 || ax >= w || ay < 0 || ay >= h
    bx = (sx + dy) / 2
    by = (sy - dx) / 2
    next if bx < 0 || bx >= w || by < 0 || by >= h
    if t[ay][ax] && t[by][bx]
      c2 += 1
      c1 += 1 if dx.abs == dy.abs
    end
  end
end
puts c1 / 2 * 1 == c1 / 2 ? c1 / 2 : c1 / 2
puts c2 / 2
