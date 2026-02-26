# Sorting & Searching 3: Top K Frequent Elements

## Problem
Given an integer array, return the `k` most frequent elements.

## Example
**Input:** `nums = [1,1,1,2,2,3], k = 2`
**Output:** `[1,2]`

**Input:** `nums = [1], k = 1`
**Output:** `[1]`

## Approach
Count frequencies with a hash, then sort by frequency and take top k.

## Pseudocode
```
freq = {}
for each num: freq[num] += 1

return freq.sort_by { frequency }.last(k).map { element }
```

## Complexity
- **Time:** O(n log n)
- **Space:** O(n)
