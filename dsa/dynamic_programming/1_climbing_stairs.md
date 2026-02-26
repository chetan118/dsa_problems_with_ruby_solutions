# Dynamic Programming 1: Climbing Stairs

## Problem
You are climbing a staircase with `n` steps. Each time you can climb 1 or 2 steps. In how many distinct ways can you climb to the top?

## Examples
**Input:** `n = 2` → **Output:** `2` (1+1, 2)
**Input:** `n = 3` → **Output:** `3` (1+1+1, 1+2, 2+1)

## Approach
This is essentially Fibonacci. The number of ways to reach step n = ways to reach step (n-1) + ways to reach step (n-2).

## Pseudocode
```
if n <= 2: return n

prev2 = 1   # ways to reach step 1
prev1 = 2   # ways to reach step 2

for i from 3 to n:
    current = prev1 + prev2
    prev2 = prev1
    prev1 = current

return prev1
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
