# Two Pointers 1: Two Sum II (Sorted Array)

## Problem
Given a **sorted** array of integers, find two numbers that add up to a target. Return their 1-indexed positions.

## Example
**Input:** `numbers = [2,7,11,15], target = 9`
**Output:** `[1, 2]` (numbers[0] + numbers[1] = 2 + 7 = 9)

## Approach
Use two pointers at both ends. If sum is too big, move right pointer left. If sum is too small, move left pointer right.

## Pseudocode
```
left = 0
right = arr.length - 1

while left < right:
    sum = arr[left] + arr[right]
    if sum == target:   return [left+1, right+1]
    if sum < target:    left += 1
    if sum > target:    right -= 1
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
