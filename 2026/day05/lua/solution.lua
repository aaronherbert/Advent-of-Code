local input = io.read('a')
local ops = {}
for tok in input:gmatch("%[(.-)%]") do
  local f
  if tok == "oct" then
    f = function(n) return tonumber(string.format("%o", n)) end
  elseif tok == "bksp" then
    f = function(n)
      local s = tostring(n)
      s = s:sub(1, -2)
      if s == "" then return 0 end
      return tonumber(s)
    end
  elseif tok:sub(1, 1) == "*" then
    local a = tonumber(tok:sub(2))
    f = function(n) return n * a end
  elseif tok:sub(1, 1) == "/" then
    local a = tonumber(tok:sub(2))
    f = function(n) return n // a end
  elseif tok:find("->", 1, true) then
    local a, b = tok:match("^(%d+)%->(%d+)$")
    f = function(n)
      local s = tostring(n):gsub(a, b)
      return tonumber(s)
    end
  else
    local a = tok
    f = function(n)
      if n == 0 then return tonumber(a) end
      return tonumber(tostring(n) .. a)
    end
  end
  ops[#ops + 1] = f
end

-- part 1
local seen = {[0] = true}
local frontier = {0}
for _ = 1, 3 do
  local nxt = {}
  for _, n in ipairs(frontier) do
    for _, f in ipairs(ops) do
      local r = f(n)
      if r and not seen[r] then
        seen[r] = true
        nxt[#nxt + 1] = r
      end
    end
  end
  frontier = nxt
end
local s1 = 0
for k in pairs(seen) do s1 = s1 + k end

-- part 2
local vis = {[0] = true}
local queue = {0}
local head = 1
local s2 = 0
while head <= #queue do
  local n = queue[head]; head = head + 1
  s2 = s2 + n
  for _, f in ipairs(ops) do
    local r = f(n)
    if r and r <= 9999 and r >= 0 and not vis[r] then
      vis[r] = true
      queue[#queue + 1] = r
    end
  end
end

print(string.format("%d", s1))
print(string.format("%d", s2))
