trajectory = {}
print("Choose starting number")
n = tonumber(io.read())
table.insert(trajectory , n)
while n ~= 1 do
 if n % 2 == 0 then
   n = n / 2
 else
  n = n * 3 + 1
end
table.insert(trajectory , n)
if n == 1 then
 print("Press enter to see list")
 io.read()
 print("Step\tValue")
 print("————————")
 for i, v in ipairs(trajectory) do
  print(string.format("%d\t" .. "|" .. "\t%d", i, math.floor(v)))
 end 
end
end
