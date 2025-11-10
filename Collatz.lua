trajectory = {}
print("Choose starting number")
n = tonumber(io.read())
table.insert(trajectory , n)
::start::
function is_even(n)
  return n % 2 == 0
end

if is_even(n) then
  n = n / 2
else
  n = n * 3 + 1
end

table.insert(trajectory , n)
if n == 1 then
  goto stop
end
goto start
::stop::
print("Press enter to see list")
io.read()

print("Step\tValue")
print("————————")
for i, v in ipairs(trajectory) do
  print(string.format("%d\t" .. "|" .. "\t%d", i, math.floor(v)))
end
