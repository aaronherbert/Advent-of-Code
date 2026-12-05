btns = $stdin.read.scan(/\[([^\]]+)\]/).flatten

def apply(b, v)
  if b =~ /\A\d+\z/
    s = v.to_s
    (s == "0" ? b : s + b).to_i
  elsif b =~ /\A\*(\d+)\z/
    v * $1.to_i
  elsif b =~ /\A\/(\d+)\z/
    d = $1.to_i
    d == 0 ? nil : v / d
  elsif b =~ /\A(\d+)->(\d+)\z/
    v.to_s.gsub($1, $2).to_i
  elsif b == "oct"
    v.to_s(8).to_i
  elsif b == "bksp"
    v / 10
  end
end

# Part 1
seen = { 0 => true }
frontier = [0]
3.times do
  nxt = []
  frontier.each do |v|
    btns.each do |b|
      r = apply(b, v)
      next if r.nil? || seen[r]
      seen[r] = true
      nxt << r
    end
  end
  frontier = nxt
end
p1 = seen.keys.sum

# Part 2
seen = { 0 => true }
frontier = [0]
until frontier.empty?
  nxt = []
  frontier.each do |v|
    btns.each do |b|
      r = apply(b, v)
      next if r.nil? || r >= 10000 || seen[r]
      seen[r] = true
      nxt << r
    end
  end
  frontier = nxt
end
p2 = seen.keys.sum

puts p1
puts p2
