# ============================================================
# Trees & BST 3: Level Order Traversal (BFS on Tree)
# ============================================================
#
# KEY CONCEPTS:
#   - BFS on tree: same queue technique as Rotting Oranges
#     but applied to a tree instead of a grid
#   - queue.length.times: snapshot the current level size so
#     newly added children don't mix into the current level
#   - queue << node.left if node.left: only enqueue non-nil children
#   - result << level: build result as array of arrays (one per level)
#   - Same pattern as graph BFS — just different data structure
#
# ============================================================

class TreeNode
  attr_accessor :val, :left, :right
  def initialize(val = 0, left = nil, right = nil)
    @val = val; @left = left; @right = right
  end
end

def level_order(root)
  return [] if root.nil?

  queue = [root]
  result = []

  until queue.empty?
    level = []
    queue.length.times do       # process exactly this level
      node = queue.shift
      level << node.val
      queue << node.left  if node.left
      queue << node.right if node.right
    end
    result << level
  end

  result
end

# Build tree:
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

puts level_order(root).inspect  # Expected: [[3],[9,20],[15,7]]
puts level_order(nil).inspect   # Expected: []
