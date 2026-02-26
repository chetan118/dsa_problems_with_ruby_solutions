# Binary Search 1: Classic Binary Search

## Problem
Given a sorted array of integers and a target, return the index of the target. If not found, return `-1`.

## Example
**Input:** `nums = [-1,0,3,5,9,12], target = 9`
**Output:** `4`

## Approach
Repeatedly halve the search space by comparing the middle element to the target.

## Pseudocode
```
left = 0
right = nums.length - 1

while left <= right:
    mid = (left + right) / 2
    if nums[mid] == target: return mid
    if nums[mid] < target:  left = mid + 1   # search right half
    else:                   right = mid - 1  # search left half

return -1
```

## Complexity
- **Time:** O(log n)
- **Space:** O(1)
