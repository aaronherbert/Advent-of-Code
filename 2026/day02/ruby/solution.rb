s = $stdin.read.downcase.gsub(/[^roygbv]/, "")
order = "roygbv"
codes = s.each_char.map { |c| order.index(c) }

pos = 0
total = 0
codes.each do |c|
  d = (c - pos) % 6
  d = 6 if d == 0
  total += d
  pos = c
end
puts total

cnt = Array.new(6, 0)
codes.each { |c| cnt[c] += 1 }
pos = 0
total2 = 0
codes.size.times do
  6.times do |d0|
    d = 6 - d0
    c = (pos + d) % 6
    if cnt[c] > 0
      cnt[c] -= 1
      total2 += d
      pos = c
      break
    end
  end
end
puts total2
