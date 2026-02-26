# ============================================================
# Dynamic Programming 1: Climbing Stairs
# ============================================================
#
# KEY CONCEPTS:
#   - DP bottom-up: build solution from smaller subproblems up
#   - Recurrence relation: ways(n) = ways(n-1) + ways(n-2)
#     (same as Fibonacci sequence!)
#   - Space optimization: we only need last 2 values,
#     no need to store entire dp array
#   - Base cases: n=1 → 1 way, n=2 → 2 ways
#
# ============================================================

def climb_stairs(n)
  return n if n <= 2

  prev2 = 1  # ways to reach step 1
  prev1 = 2  # ways to reach step 2

  (3..n).each do
    current = prev1 + prev2
    prev2 = prev1
    prev1 = current
  end

  prev1
end

puts climb_stairs(2)   # Expected: 2
puts climb_stairs(3)   # Expected: 3
puts climb_stairs(5)   # Expected: 8
puts climb_stairs(10)  # Expected: 89
