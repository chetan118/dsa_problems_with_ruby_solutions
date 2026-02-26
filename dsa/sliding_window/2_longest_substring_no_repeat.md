# Sliding Window 2: Longest Substring Without Repeating Characters

## Problem
Given a string, find the length of the longest substring without repeating characters.

## Examples
**Input:** `s = "abcabcbb"`
**Output:** `3` (substring `"abc"`)

**Input:** `s = "bbbbb"`
**Output:** `1` (substring `"b"`)

## Approach
Use a sliding window with a hash to track character positions. When a duplicate is found, move the left pointer past the previous occurrence.

## Pseudocode
```
left = 0
max_len = 0
char_index = {}   # stores last seen index of each character

for right from 0 to s.length - 1:
    if s[right] is in char_index AND char_index[s[right]] >= left:
        left = char_index[s[right]] + 1   # shrink window
    char_index[s[right]] = right
    max_len = max(max_len, right - left + 1)

return max_len
```

## Complexity
- **Time:** O(n)
- **Space:** O(n)
