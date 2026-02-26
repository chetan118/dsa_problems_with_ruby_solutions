# Sliding Window 3: Minimum Size Subarray Sum

## Problem
Given an array of positive integers and a target sum, return the **minimum length** of a subarray whose sum is greater than or equal to target. If no such subarray exists, return `0`.

## Examples
**Input:** `target = 7, nums = [2,3,1,2,4,3]`
**Output:** `2` (subarray `[4,3]`)

**Input:** `target = 4, nums = [1,4,4]`
**Output:** `1`

## Approach
Variable size sliding window. Expand right pointer to grow the window, shrink from left when sum >= target, tracking minimum length.

## Pseudocode
```
left = 0
window_sum = 0
min_len = infinity

for right from 0 to nums.length - 1:
    window_sum += nums[right]        # expand window

    while window_sum >= target:
        min_len = min(min_len, right - left + 1)
        window_sum -= nums[left]     # shrink window
        left += 1

return min_len == infinity ? 0 : min_len
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
