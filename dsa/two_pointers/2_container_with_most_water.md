# Two Pointers 2: Container With Most Water

## Problem
Given an array where each element represents a vertical line of that height, find two lines that together with the x-axis form a container that holds the most water.

## Example
**Input:** `height = [1,8,6,2,5,4,8,3,7]`
**Output:** `49` (lines at index 1 and 8, min(8,7) * (8-1) = 7*7 = 49)

## Approach
Two pointers from both ends. Always move the pointer with the **shorter** line inward — moving the taller one can only decrease area.

## Pseudocode
```
left = 0
right = height.length - 1
max_water = 0

while left < right:
    h = min(height[left], height[right])
    w = right - left
    max_water = max(max_water, h * w)

    if height[left] < height[right]:
        left += 1    # move shorter line inward
    else:
        right -= 1
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
