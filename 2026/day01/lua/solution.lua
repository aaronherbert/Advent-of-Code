local data = io.read('a')
local counts = {}
for n in data:gmatch("%-?%d+") do
  local v = math.tointeger(tonumber(n))
  counts[v] = (counts[v] or 0) + 1
end
local arr = {}
for id, c in pairs(counts) do arr[#arr + 1] = {id = id, c = c} end
table.sort(arr, function(a, b)
  if a.c ~= b.c then return a.c > b.c end
  return a.id < b.id
end)
local n = #arr
local p1 = arr[1].id * arr[2].id * arr[3].id
local p2 = arr[n].id * arr[n - 1].id * arr[n - 2].id
print(p1)
print(p2)
