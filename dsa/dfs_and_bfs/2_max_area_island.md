# 2. Max Area of Island

## Problem
Given a binary grid, return the maximum area of an island (number of connected `1`s). If there is no island, return `0`.

## Examples

### Example 1
**Input:**
```
grid = [
  [0,1,1,0],
  [1,1,0,0],
  [0,1,0,1]
]
```
**Output:** `4`

### Example 2
**Input:**
```
grid = [
  [1,1,0,0,0],
  [1,1,0,0,0],
  [0,0,0,1,1],
  [0,0,0,1,1]
]
```
**Output:** `4`

## Approach
Same DFS flood-fill as Number of Islands, but DFS **returns the size** of each island. Track the maximum size across all islands.

## Pseudocode
```
max_area = 0
for each cell (i, j):
    if grid[i][j] == 1:
        max_area = max(max_area, dfs(grid, i, j))

dfs(grid, i, j):
    if out of bounds OR grid[i][j] == 0: return 0
    grid[i][j] = 0    # sink the cell
    return 1 + dfs(down) + dfs(up) + dfs(right) + dfs(left)
    # each recursive call returns its area, summed up = total island size
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
