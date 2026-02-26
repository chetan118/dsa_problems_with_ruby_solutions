# Sorting & Searching 2: Find K Closest Elements

## Problem
Given a sorted array, an integer `k`, and a value `x`, return the `k` closest elements to `x` in the array. Result should be sorted.

## Example
**Input:** `arr = [1,2,3,4,5], k = 4, x = 3`
**Output:** `[1,2,3,4]`

**Input:** `arr = [1,2,3,4,5], k = 4, x = -1`
**Output:** `[1,2,3,4]`

## Approach
Binary search for the left boundary of the window of size k. Compare distances of the leftmost candidates to narrow the window.

## Pseudocode
```
left = 0
right = arr.length - k   # window of size k fits between 0 and this

while left < right:
    mid = (left + right) / 2
    if x - arr[mid] > arr[mid + k] - x:
        left = mid + 1   # right side is closer
    else:
        right = mid      # left side is closer (or equal)

return arr[left...left + k]
```

## Complexity
- **Time:** O(log(n-k) + k)
- **Space:** O(1)
