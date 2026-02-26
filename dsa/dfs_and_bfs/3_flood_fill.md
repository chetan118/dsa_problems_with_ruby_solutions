# 3. Flood Fill

## Problem
Given an image represented by an m x n grid of integers, a starting pixel `(sr, sc)`, and a new color, perform a flood fill starting from the starting pixel — like the paint bucket tool in MS Paint.

A flood fill replaces the color of the starting pixel and all connected pixels of the same color with the new color.

## Examples

### Example 1
**Input:**
```
image = [
  [1,1,1],
  [1,1,0],
  [1,0,1]
]
sr = 1, sc = 1, color = 2
```
**Output:**
```
[
  [2,2,2],
  [2,2,0],
  [2,0,1]
]
```

### Example 2 (Edge case: same color)
**Input:**
```
image = [
  [0,0,0],
  [0,1,1],
  [0,0,0]
]
sr = 1, sc = 1, color = 1
```
**Output:** No change — starting pixel already has the new color.

## Approach
DFS from `(sr, sc)`, replacing the original color with the new color. Stop when hitting a different color or boundary. Handle the edge case where the starting pixel already has the new color to avoid infinite recursion.

## Pseudocode
```
original_color = image[sr][sc]
if original_color == new_color: return image   # edge case: avoid infinite loop

dfs(image, sr, sc, original_color, new_color):
    if out of bounds: return
    if image[i][j] != original_color: return   # different color, stop
    image[i][j] = new_color                    # fill with new color
    dfs in all 4 directions
```

## Complexity
- **Time:** O(m × n)
- **Space:** O(m × n)
