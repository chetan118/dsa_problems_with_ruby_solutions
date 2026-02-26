# Stack & Queue 2: Daily Temperatures

## Problem
Given an array of daily temperatures, return an array where each element is the number of days until a warmer temperature. If no warmer day exists, put `0`.

## Example
**Input:** `temperatures = [73,74,75,71,69,72,76,73]`
**Output:** `[1,1,4,2,1,1,0,0]`

## Approach
Monotonic decreasing stack. Store indices of unresolved days. When a warmer day is found, pop and calculate the gap.

## Pseudocode
```
result = array of zeros (same size as temps)
stack = []   # stores indices of unresolved days

for i from 0 to temps.length - 1:
    while stack not empty AND temps[i] > temps[stack.top]:
        idx = stack.pop
        result[idx] = i - idx   # days until warmer
    stack.push(i)

return result
```

## Complexity
- **Time:** O(n)
- **Space:** O(n)
