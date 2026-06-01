trajectory = {} --Initiate the trajectory table
io.write("Choose starting number: ")
io.flush()
n = tonumber(io.read()) --Ask for number to be used
original_n = n --Create a original_n variable that always stores the number
table.insert(trajectory , n) --Lines 6-12 insert the first number into the table and apply the conjecture
while n ~= 1 do
 if n % 2 == 0 then
   n = n / 2
 else
  n = n * 3 + 1
end
table.insert(trajectory , n)
if n == 1 then --Lines 14-24 create and then print csv code that can later be used in something like python or R programming languages
 csv = ""
 for i, v in ipairs(trajectory) do
  csv = csv .. "\n" .. string.format("%d" .. ", " .. "%d", i, math.floor(v))
 end

print("Press enter to see list and save as csv file")
io.read()
file = io.open("Collatz" .. original_n .. ".csv", "w")
file:write("Step, Value" .. csv)
file:close()
io.write("Step, Value")
io.flush()
print(csv)
io.write("Press any key to continue...")
io.flush()
io.read()
end
end
