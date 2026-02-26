# 6. Surrounded Regions

## Problem
You have an m x n grid containing `'X'` and `'O'`. Capture all regions of `'O'` that are **completely surrounded by** `'X'` by flipping them to `'X'`.

A region is **not captured** if any `'O'` in it is on the **border** of the grid.

## Example

**Input:**
```
board = [
  ["X","X","X","X"],
  ["X","O","O","X"],
  ["X","X","O","X"],
  ["X","O","X","X"]
]
```
**Output:**
```
[
  ["X","X","X","X"],
  ["X","X","X","X"],
  ["X","X","X","X"],
  ["X","O","X","X"]   ← border O survives!
]
```

## Approach
Reverse thinking — instead of finding surrounded regions (hard), find the **safe ones** first and protect them.

1. Find all `'O'`s on the border → DFS to mark them and their connected `'O'`s as safe (`'S'`)
2. Flip all remaining `'O'`s to `'X'` (they are surrounded)
3. Flip all `'S'` back to `'O'` (restore the safe ones)

## Pseudocode
```
# Step 1: mark border O's and connected O's as safe ('S')
for each cell on the 4 borders:
    if cell == 'O': dfs(board, i, j)

# Step 2 & 3: flip accordingly
for each cell in grid:
    if cell == 'O' → 'X'   (surrounded, capture it)
    if cell == 'S' → 'O'   (safe, restore it)

dfs(board, i, j):
    if out of bounds OR board[i][j] != 'O': return
    board[i][j] = 'S'   # mark as safe
    dfs in all 4 directions
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
