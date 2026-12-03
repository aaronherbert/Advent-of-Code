local rows = {}
for line in io.lines() do
  if #line > 0 then rows[#rows + 1] = line end
end
local H = #rows
local W = #rows[1]
local g = {}
for i = 0, H - 1 do
  local r = {}
  local s = rows[i + 1]
  for j = 0, W - 1 do
    r[j] = (s:byte(j + 1) == 35)
  end
  g[i] = r
end

local p1, p2 = 0, 0
for x = 0, H - 1 do
  local gx = g[x]
  for y = 0, W - 1 do
    if gx[y] then
      for a = 1, H - 1 - x do
        local row2 = g[x + a]
        local maxb = W - 1 - y
        if maxb > x then maxb = x end
        for b = 0, maxb do
          if row2[y + b] then
            local yw = y + a
            if yw < W then
              local xw = x - b
              if g[xw][yw] then
                local x3 = x + a - b
                local y3 = y + a + b
                if y3 < W and x3 >= 0 and x3 < H and g[x3][y3] then
                  p2 = p2 + 1
                  if b == 0 then p1 = p1 + 1 end
                end
              end
            end
          end
        end
      end
    end
  end
end
print(p1)
print(p2)
