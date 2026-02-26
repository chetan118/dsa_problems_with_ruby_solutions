# Trees & BST 1: Maximum Depth of Binary Tree

## Problem
Given the root of a binary tree, return its maximum depth (number of nodes along the longest path from root to leaf).

## Example
```
    3
   / \
  9  20
    /  \
   15   7
```
**Output:** `3`

## Approach
DFS recursion. The depth of a node = 1 + max(depth of left subtree, depth of right subtree).

## Pseudocode
```
max_depth(node):
    if node is nil: return 0
    return 1 + max(max_depth(node.left), max_depth(node.right))
```

## Complexity
- **Time:** O(n)
- **Space:** O(h) where h is the height of the tree
