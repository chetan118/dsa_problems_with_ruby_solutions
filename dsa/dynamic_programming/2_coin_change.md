# Dynamic Programming 2: Coin Change

## Problem
Given an array of coin denominations and a target amount, return the **fewest number of coins** needed to make up the amount. If it's impossible, return `-1`.

## Examples
**Input:** `coins = [1,5,10], amount = 11`
**Output:** `2` (10 + 1)

**Input:** `coins = [2], amount = 3`
**Output:** `-1`

## Approach
Build a dp array where `dp[i]` = minimum coins to make amount `i`. For each amount, try every coin and take the minimum.

## Pseudocode
```
dp = array of size (amount+1) filled with infinity
dp[0] = 0   # base case: 0 coins to make amount 0

for i from 1 to amount:
    for each coin:
        if coin <= i:
            dp[i] = min(dp[i], dp[i - coin] + 1)

return dp[amount] == infinity ? -1 : dp[amount]
```

## Complexity
- **Time:** O(amount × coins)
- **Space:** O(amount)
