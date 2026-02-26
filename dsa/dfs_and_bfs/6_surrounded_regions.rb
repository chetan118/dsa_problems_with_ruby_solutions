# ============================================================
# 6. Surrounded Regions
# ============================================================
#
# KEY CONCEPTS:
#   - Reverse thinking: instead of finding surrounded regions,
#     find the SAFE ones first (border-connected O's)
#   - Temporary marker 'S': use a third state to distinguish
#     "safe O" from "surrounded O" during processing
#   - Border iteration: iterate all 4 edges of the grid
#     (top row, bottom row, left col, right col)
#   - Two-pass approach:
#       Pass 1 → DFS from borders to mark safe O's as 'S'
#       Pass 2 → flip O→X (surrounded) and S→O (safe/restore)
#   - each_with_index + map!: in-place mutation of the grid
#
# ============================================================

def solve(board)
  rows = board.length
  cols = board[0].length

  # Step 1: mark all border-connected O's as safe ('S')
  (0...cols).each do |j|
    dfs(board, 0,      j)  # top row
    dfs(board, rows-1, j)  # bottom row
  end
  (0...rows).each do |i|
    dfs(board, i, 0)       # left col
    dfs(board, i, cols-1)  # right col
  end

  # Step 2 & 3: flip O→X (surrounded) and S→O (safe/restore)
  board.each_with_index do |row, i|
    row.each_with_index do |cell, j|
      if cell == "O"
        board[i][j] = "X"   # surrounded, capture it
      elsif cell == "S"
        board[i][j] = "O"   # safe, restore it
      end
    end
  end

  board
end

def dfs(board, i, j)
  return if i < 0 || i >= board.length       # out of bounds (rows)
  return if j < 0 || j >= board[0].length    # out of bounds (cols)
  return if board[i][j] != "O"               # not an O, stop

  board[i][j] = "S"  # mark as safe

  dfs(board, i+1, j)  # down
  dfs(board, i-1, j)  # up
  dfs(board, i, j+1)  # right
  dfs(board, i, j-1)  # left
end

# Example 1
board1 = [
  ["X","X","X","X"],
  ["X","O","O","X"],
  ["X","X","O","X"],
  ["X","O","X","X"]
]

puts "Output:"
solve(board1).each { |row| puts row.inspect }
# Expected:
# ["X", "X", "X", "X"]
# ["X", "X", "X", "X"]
# ["X", "X", "X", "X"]
# ["X", "O", "X", "X"]
