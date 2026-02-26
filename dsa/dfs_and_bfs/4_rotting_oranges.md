# 4. Rotting Oranges

## Problem
You have a grid where:
- `0` = empty cell
- `1` = fresh orange
- `2` = rotten orange

Every minute, a rotten orange spreads rot to adjacent fresh oranges (up, down, left, right). Return the **minimum number of minutes** until no fresh oranges remain. If it is impossible, return `-1`.

## Examples

### Example 1
**Input:**
```
grid = [
  [2,1,1],
  [1,1,0],
  [0,1,1]
]
```
**Output:** `4`

### Example 2
**Input:**
```
grid = [
  [2,1,1],
  [0,1,0],
  [1,0,1]
]
```
**Output:** `-1` (bottom-left orange can never rot)

### Example 3
**Input:**
```
grid = [[0,2]]
```
**Output:** `0` (no fresh oranges)

## Approach
BFS starting from **all** initially rotten oranges simultaneously. Process level by level — each level represents one minute. Track fresh orange count; if it reaches 0, return minutes elapsed.

## Pseudocode
```
queue = all initially rotten oranges [i, j]
fresh = count of all fresh oranges

if fresh == 0: return 0   # edge case

minutes = 0
until queue is empty:
    minutes += 1
    process exactly queue.length cells (one full minute):
        for each rotten orange [i, j]:
            for each of 4 neighbors:
                if neighbor is fresh:
                    mark as rotten
                    fresh -= 1
                    add to queue

return fresh == 0 ? minutes - 1 : -1
# minutes - 1 because we incremented once after the last batch
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
