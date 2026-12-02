local s = io.read('a')
local idx = {r=0, o=1, y=2, g=3, b=4, v=5}
local prog = {}
local counts = {0,0,0,0,0,0}
for ch in s:gmatch("[roygbv]") do
  local c = idx[ch]
  prog[#prog+1] = c
  counts[c+1] = counts[c+1] + 1
end

local p, total = 0, 0
for i = 1, #prog do
  local c = prog[i]
  local d = (c - p) % 6
  if d == 0 then d = 6 end
  total = total + d
  p = c
end

local t2 = 0
p = 0
for _ = 1, #prog do
  for d = 6, 1, -1 do
    local c = (p + d) % 6
    if counts[c+1] > 0 then
      counts[c+1] = counts[c+1] - 1
      t2 = t2 + d
      p = c
      break
    end
  end
end

print(total)
print(t2)
