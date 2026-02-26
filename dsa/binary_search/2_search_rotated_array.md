# Binary Search 2: Search in Rotated Sorted Array

## Problem
A sorted array has been rotated at some pivot. Given the rotated array and a target, return its index or `-1`.

## Example
**Input:** `nums = [4,5,6,7,0,1,2], target = 0`
**Output:** `4`

## Approach
Binary search still works — one half is always normally sorted. Check which half is sorted, then determine if target lies in it.

## Pseudocode
```
left = 0, right = nums.length - 1

while left <= right:
    mid = (left + right) / 2
    if nums[mid] == target: return mid

    if left half is sorted (nums[left] <= nums[mid]):
        if target is in left half:  right = mid - 1
        else:                       left  = mid + 1
    else (right half is sorted):
        if target is in right half: left  = mid + 1
        else:                       right = mid - 1

return -1
```

## Complexity
- **Time:** O(log n)
- **Space:** O(1)
