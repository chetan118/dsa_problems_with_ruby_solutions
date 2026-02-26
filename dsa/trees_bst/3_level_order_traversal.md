# Trees & BST 3: Level Order Traversal (BFS on Tree)

## Problem
Given the root of a binary tree, return the level order traversal of its nodes' values (left to right, level by level).

## Example
```
    3
   / \
  9  20
    /  \
   15   7
```
**Output:** `[[3],[9,20],[15,7]]`

## Approach
BFS using a queue. Process all nodes at the current level before moving to the next.

## Pseudocode
```
if root is nil: return []
queue = [root]
result = []

while queue is not empty:
    level = []
    queue.length.times:           # process one level at a time
        node = queue.shift
        level << node.val
        queue << node.left  if node.left
        queue << node.right if node.right
    result << level

return result
```

## Complexity
- **Time:** O(n)
- **Space:** O(n)
