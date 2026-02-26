# Binary Search 3: Find Minimum in Rotated Sorted Array

## Problem
Given a rotated sorted array of unique integers, find the minimum element.

## Example
**Input:** `nums = [3,4,5,1,2]`
**Output:** `1`

**Input:** `nums = [4,5,6,7,0,1,2]`
**Output:** `0`

## Approach
Binary search for the pivot point — the minimum is always at the start of the unsorted half.

## Pseudocode
```
left = 0, right = nums.length - 1

while left < right:
    mid = (left + right) / 2
    if nums[mid] > nums[right]:
        left = mid + 1   # min is in right half
    else:
        right = mid      # min is in left half (including mid)

return nums[left]
```

## Complexity
- **Time:** O(log n)
- **Space:** O(1)
