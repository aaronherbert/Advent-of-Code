ids = $stdin.read.split.map(&:to_i)
counts = Hash.new(0)
ids.each { |x| counts[x] += 1 }
sorted = counts.sort_by { |k, v| [v, k] }
puts sorted.last(3).map(&:first).reduce(:*)
puts sorted.first(3).map(&:first).reduce(:*)
