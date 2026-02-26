# Two Pointers 3: 3Sum

## Problem
Given an integer array, return all unique triplets `[a, b, c]` such that `a + b + c = 0`.

## Example
**Input:** `nums = [-1,0,1,2,-1,-4]`
**Output:** `[[-1,-1,2],[-1,0,1]]`

## Approach
Sort the array. For each element, use two pointers on the remaining subarray to find pairs that sum to the negative of that element.

## Pseudocode
```
sort(nums)
result = []

for i from 0 to nums.length - 3:
    if i > 0 AND nums[i] == nums[i-1]: skip  # avoid duplicates

    left = i + 1
    right = nums.length - 1

    while left < right:
        sum = nums[i] + nums[left] + nums[right]
        if sum == 0:
            result << [nums[i], nums[left], nums[right]]
            skip duplicate left and right values
            left += 1, right -= 1
        if sum < 0: left += 1
        if sum > 0: right -= 1

return result
```

## Complexity
- **Time:** O(n²)
- **Space:** O(n)
