# ============================================================
# Trees & BST 1: Maximum Depth of Binary Tree
# ============================================================
#
# KEY CONCEPTS:
#   - Tree node: has val, left child, right child
#   - Recursive DFS: each call solves the subproblem for one node
#   - Base case: nil node has depth 0
#   - Depth formula: 1 (current node) + max(left depth, right depth)
#   - This is a post-order traversal: process children before parent
#
# ============================================================

class TreeNode
  attr_accessor :val, :left, :right
  def initialize(val = 0, left = nil, right = nil)
    @val = val
    @left = left
    @right = right
  end
end

def max_depth(root)
  return 0 if root.nil?
  1 + [max_depth(root.left), max_depth(root.right)].max
end

# Build example tree:
#     3
#    / \
#   9  20
#     /  \
#    15   7
root = TreeNode.new(3)
root.left = TreeNode.new(9)
root.right = TreeNode.new(20)
root.right.left = TreeNode.new(15)
root.right.right = TreeNode.new(7)

puts max_depth(root)           # Expected: 3
puts max_depth(TreeNode.new(1)) # Expected: 1
puts max_depth(nil)             # Expected: 0
