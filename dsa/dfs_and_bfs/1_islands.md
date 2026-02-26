# 1. Number of Islands

## Problem
Given an m x n 2D binary grid which represents a map of '1' (land) and '0' (water), return the number of islands.

An island is surrounded by water and is formed by connecting adjacent lands horizontally or vertically. You may assume all four edges of the grid are surrounded by water.

## Examples

### Example 1
**Input:**
```
grid = [
  ["1","1","1","1","0"],
  ["1","1","0","1","0"],
  ["1","1","0","0","0"],
  ["0","0","0","0","0"]
]
```
**Output:** `1`

### Example 2
**Input:**
```
grid = [
  ["1","1","0","0","0"],
  ["1","1","0","0","0"],
  ["0","0","1","0","0"],
  ["0","0","0","1","1"]
]
```
**Output:** `3`

## Approach
Use DFS flood-fill. When a `"1"` is found, increment the counter and sink the entire island by marking all connected `"1"`s as `"0"`.

## Pseudocode
```
count = 0
for each cell (i, j):
    if grid[i][j] == "1":
        count += 1
        dfs(grid, i, j)   # sink the whole island

dfs(grid, i, j):
    if out of bounds OR grid[i][j] == "0": return
    grid[i][j] = "0"      # mark as visited / sink it
    dfs(i+1, j)           # down
    dfs(i-1, j)           # up
    dfs(i, j+1)           # right
    dfs(i, j-1)           # left
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
