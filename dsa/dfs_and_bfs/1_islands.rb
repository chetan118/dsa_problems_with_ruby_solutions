# ============================================================
# 1. Number of Islands
# ============================================================
#
# KEY CONCEPTS:
#   - DFS (Depth-First Search): recursively explore all connected cells
#   - Flood Fill: sink visited land cells by marking them as "0"
#     so we don't count the same island twice
#   - each_with_index: iterate over grid with row/col indices
#   - In Ruby, last evaluated expression is the implicit return value
#
# ============================================================

def num_islands(grid)
  count = 0

  grid.each_with_index do |row, i|
    row.each_with_index do |cell, j|
      if cell == "1"
        count += 1
        dfs(grid, i, j)
      end
    end
  end

  count
end

def dfs(grid, i, j)
  return if i < 0 || i >= grid.length      # out of bounds (rows)
  return if j < 0 || j >= grid[0].length   # out of bounds (cols)
  return if grid[i][j] == "0"              # water or already visited

  grid[i][j] = "0"  # sink the cell (mark as visited)

  # explore all 4 directions
  dfs(grid, i+1, j)  # down
  dfs(grid, i-1, j)  # up
  dfs(grid, i, j+1)  # right
  dfs(grid, i, j-1)  # left
end

# Example 1
grid1 = [
  ["1","1","1","1","0"],
  ["1","1","0","1","0"],
  ["1","1","0","0","0"],
  ["0","0","0","0","0"]
]

# Example 2
grid2 = [
  ["1","1","0","0","0"],
  ["1","1","0","0","0"],
  ["0","0","1","0","0"],
  ["0","0","0","1","1"]
]

puts "Example 1 Output: #{num_islands(grid1)}"  # Expected: 1
puts "Example 2 Output: #{num_islands(grid2)}"  # Expected: 3
