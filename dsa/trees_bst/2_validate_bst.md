# Trees & BST 2: Validate Binary Search Tree

## Problem
Given the root of a binary tree, determine if it is a valid BST. A valid BST has:
- Left subtree nodes with values **less than** the node
- Right subtree nodes with values **greater than** the node
- Both subtrees are also valid BSTs

## Example
```
    2
   / \
  1   3       → true

    5
   / \
  1   4
     / \
    3   6     → false (4 is in right subtree of 5 but 4 < 5)
```

## Approach
DFS with min/max bounds. Pass allowed range down to each node — left child gets upper bound, right child gets lower bound.

## Pseudocode
```
validate(node, min, max):
    if node is nil: return true
    if node.val <= min OR node.val >= max: return false
    return validate(node.left,  min,      node.val) AND
           validate(node.right, node.val, max)

call: validate(root, -infinity, +infinity)
```

## Complexity
- **Time:** O(n)
- **Space:** O(h)
