# ============================================================
# Stack & Queue 2: Daily Temperatures
# ============================================================
#
# KEY CONCEPTS:
#   - Monotonic stack: stack that maintains a decreasing order
#     of temperatures (indices of unsolved days)
#   - Store indices not values: so we can calculate the distance
#     between days (i - idx)
#   - stack.last: peek at top index without removing
#   - When warmer day found: pop all cooler days and fill result
#   - Days remaining in stack at end: no warmer day → stay 0
#
# ============================================================

def daily_temperatures(temperatures)
  result = Array.new(temperatures.length, 0)
  stack = []  # stores indices of unresolved days

  temperatures.each_with_index do |temp, i|
    while !stack.empty? && temp > temperatures[stack.last]
      idx = stack.pop
      result[idx] = i - idx  # days until warmer temperature
    end
    stack.push(i)
  end

  result
end

puts daily_temperatures([73,74,75,71,69,72,76,73]).inspect  # Expected: [1,1,4,2,1,1,0,0]
puts daily_temperatures([30,40,50,60]).inspect              # Expected: [1,1,1,0]
puts daily_temperatures([30,60,90]).inspect                 # Expected: [1,1,0]
