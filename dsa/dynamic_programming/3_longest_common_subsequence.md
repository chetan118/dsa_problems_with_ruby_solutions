# Dynamic Programming 3: Longest Common Subsequence

## Problem
Given two strings, return the length of their longest common subsequence (LCS). A subsequence doesn't need to be contiguous.

## Example
**Input:** `text1 = "abcde", text2 = "ace"`
**Output:** `3` (subsequence `"ace"`)

## Approach
Build a 2D dp table where `dp[i][j]` = LCS of `text1[0..i-1]` and `text2[0..j-1]`.

## Pseudocode
```
dp = 2D array of zeros, size (m+1) x (n+1)

for i from 1 to m:
    for j from 1 to n:
        if text1[i-1] == text2[j-1]:
            dp[i][j] = dp[i-1][j-1] + 1   # characters match
        else:
            dp[i][j] = max(dp[i-1][j], dp[i][j-1])  # take best of skipping either

return dp[m][n]
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
