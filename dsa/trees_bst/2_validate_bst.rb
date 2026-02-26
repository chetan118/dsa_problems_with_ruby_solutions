# ============================================================
# Trees & BST 2: Validate Binary Search Tree
# ============================================================
#
# KEY CONCEPTS:
#   - Min/max bounds: each node must fall within a valid range
#     that narrows as we go deeper into the tree
#   - Left child: inherits the parent's upper bound (max = node.val)
#   - Right child: inherits the parent's lower bound (min = node.val)
#   - Float::INFINITY: initial bounds so root has no restriction
#   - Common mistake: only checking parent-child relationship is wrong!
#     Must check the entire subtree bounds.
#
# ============================================================

class TreeNode
  attr_accessor :val, :left, :right
  def initialize(val = 0, left = nil, right = nil)
    @val = val; @left = left; @right = right
  end
end

def is_valid_bst(root, min = -Float::INFINITY, max = Float::INFINITY)
  return true if root.nil?
  return false if root.val <= min || root.val >= max

  is_valid_bst(root.left,  min,      root.val) &&
  is_valid_bst(root.right, root.val, max)
end

# Valid BST: 2 → left:1, right:3
root1 = TreeNode.new(2, TreeNode.new(1), TreeNode.new(3))
puts is_valid_bst(root1)  # Expected: true

# Invalid BST: 5 → left:1, right:4(left:3, right:6)
root2 = TreeNode.new(5)
root2.left = TreeNode.new(1)
root2.right = TreeNode.new(4, TreeNode.new(3), TreeNode.new(6))
puts is_valid_bst(root2)  # Expected: false
