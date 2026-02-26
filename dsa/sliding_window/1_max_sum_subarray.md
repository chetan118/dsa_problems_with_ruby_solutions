# Sliding Window 1: Maximum Sum Subarray of Size K

## Problem
Given an array of integers and a number `k`, find the maximum sum of any contiguous subarray of size `k`.

## Example
**Input:** `arr = [2, 1, 5, 1, 3, 2], k = 3`
**Output:** `9` (subarray `[5, 1, 3]`)

## Approach
Use a sliding window of size k. Add the next element and remove the leftmost element as the window slides.

## Pseudocode
```
window_sum = sum of first k elements
max_sum = window_sum

for i from k to arr.length - 1:
    window_sum += arr[i]         # add new right element
    window_sum -= arr[i - k]     # remove old left element
    max_sum = max(max_sum, window_sum)

return max_sum
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
