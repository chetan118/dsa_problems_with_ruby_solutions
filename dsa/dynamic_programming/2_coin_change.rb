# ============================================================
# Dynamic Programming 2: Coin Change
# ============================================================
#
# KEY CONCEPTS:
#   - Bottom-up DP table: dp[i] stores the answer to subproblem
#     "minimum coins to make amount i"
#   - dp[0] = 0: base case — zero coins needed for amount zero
#   - dp[i - coin] + 1: reuse already-solved subproblem
#   - Float::INFINITY as initial value: lets us use .min cleanly
#   - Array.new(n, val): create array of size n filled with val
#
# ============================================================

def coin_change(coins, amount)
  dp = Array.new(amount + 1, Float::INFINITY)
  dp[0] = 0  # base case

  (1..amount).each do |i|
    coins.each do |coin|
      if coin <= i && dp[i - coin] + 1 < dp[i]
        dp[i] = dp[i - coin] + 1
      end
    end
  end

  dp[amount] == Float::INFINITY ? -1 : dp[amount]
end

puts coin_change([1,5,10], 11)  # Expected: 2
puts coin_change([2], 3)        # Expected: -1
puts coin_change([1,2,5], 11)   # Expected: 3
