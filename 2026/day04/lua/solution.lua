local function minperiod(s)
  local n = #s
  if n == 0 then return 0 end
  local b = {string.byte(s, 1, -1)}
  if n > 7000 then
    b = {}
    for i = 1, n do b[i] = string.byte(s, i) end
  end
  local stamp, val = {}, {}
  for p = 1, n do
    local ok = true
    local r = 0
    for i = 1, n do
      local c = b[i]
      if c ~= 63 then
        if stamp[r] ~= p then
          stamp[r] = p
          val[r] = c
        elseif val[r] ~= c then
          ok = false
          break
        end
      end
      r = r + 1
      if r == p then r = 0 end
    end
    if ok then return p end
  end
  return n
end

local data = io.read('a')
local total = 0
local parts = {}
for line in data:gmatch("[^\r\n]+") do
  total = total + minperiod(line)
  parts[#parts + 1] = line
end
print(total)
print(minperiod(table.concat(parts)))
