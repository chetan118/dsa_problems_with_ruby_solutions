# Sorting & Searching 1: Merge Sort

## Problem
Implement merge sort to sort an array of integers in ascending order.

## Example
**Input:** `[38, 27, 43, 3, 9, 82, 10]`
**Output:** `[3, 9, 10, 27, 38, 43, 82]`

## Approach
Divide the array in half recursively until single elements, then merge sorted halves back together.

## Pseudocode
```
merge_sort(arr):
    if arr.length <= 1: return arr
    mid = arr.length / 2
    left  = merge_sort(arr[0...mid])
    right = merge_sort(arr[mid..])
    return merge(left, right)

merge(left, right):
    result = []
    while both non-empty:
        if left[0] <= right[0]: result << left.shift
        else:                   result << right.shift
    return result + left + right   # append remainder
```

## Complexity
- **Time:** O(n log n)
- **Space:** O(n)
