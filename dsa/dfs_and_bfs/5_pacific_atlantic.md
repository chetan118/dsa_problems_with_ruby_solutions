# 5. Pacific Atlantic Water Flow

## Problem
You have an m x n grid where each cell has a height. Rain water can flow from a cell to an adjacent cell (up, down, left, right) only if the neighbor's height is **less than or equal** to the current cell's height.

- **Pacific Ocean** touches the top and left edges
- **Atlantic Ocean** touches the bottom and right edges

If it **rains** on a cell, return all cells from which water can drain to **both** oceans.

## Example

**Input:**
```
heights = [
  [1,2,2,3,5],
  [3,2,3,4,4],
  [2,4,5,3,1],
  [6,7,1,4,5],
  [5,1,1,2,4]
]
```
**Output:** `[[0,4],[1,3],[1,4],[2,2],[3,0],[3,1],[4,0]]`

## Approach
**Reverse DFS from both oceans.** Instead of checking each cell "can it reach both oceans?" (expensive), work backwards from the ocean edges inward.

Since we go **backwards**, water flows **uphill** — move to neighbors with height >= current.

## Pseudocode
```
pacific  = 2D boolean grid (all false)
atlantic = 2D boolean grid (all false)

# Seed Pacific from top row and left col
for each cell in top row:    dfs(i, j, pacific,  heights)
for each cell in left col:   dfs(i, j, pacific,  heights)

# Seed Atlantic from bottom row and right col
for each cell in bottom row: dfs(i, j, atlantic, heights)
for each cell in right col:  dfs(i, j, atlantic, heights)

# Intersection = cells reachable by both
result = []
for each cell (i, j):
    if pacific[i][j] AND atlantic[i][j]:
        result << [i, j]

dfs(heights, i, j, visited, prev_height):
    if out of bounds: return
    if visited[i][j]: return
    if heights[i][j] < prev_height: return  # can't flow backwards (uphill block)
    visited[i][j] = true
    dfs in all 4 directions passing heights[i][j] as new prev_height
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
