# ============================================================
# 2. Max Area of Island
# ============================================================
#
# KEY CONCEPTS:
#   - DFS returns a value: unlike problem 1 where dfs had no return
#     value, here dfs returns the SIZE of the island
#   - Implicit return: the last expression in a Ruby method is
#     automatically returned — no need for explicit `return`
#   - [a, b].max: Ruby way to get the maximum of two values
#   - Chained addition: 1 + dfs(...) + dfs(...) + dfs(...) + dfs(...)
#     accumulates the area across all 4 directions in one line
#
# ============================================================

def max_area_of_island(grid)
  max_area = 0

  grid.each_with_index do |row, i|
    row.each_with_index do |cell, j|
      if cell == 1
        # update max_area if this island is bigger
        max_area = [max_area, dfs(grid, i, j)].max
      end
    end
  end

  max_area
end

def dfs(grid, i, j)
  return 0 if i < 0 || i >= grid.length      # out of bounds (rows)
  return 0 if j < 0 || j >= grid[0].length   # out of bounds (cols)
  return 0 if grid[i][j] == 0                # water or already visited

  grid[i][j] = 0  # sink the cell (mark as visited)

  # return 1 (this cell) + area of all 4 directions
  1 + dfs(grid, i+1, j) + dfs(grid, i-1, j) + dfs(grid, i, j+1) + dfs(grid, i, j-1)
end

# Example 1
grid1 = [
  [0,1,1,0],
  [1,1,0,0],
  [0,1,0,1]
]

# Example 2
grid2 = [
  [1,1,0,0,0],
  [1,1,0,0,0],
  [0,0,0,1,1],
  [0,0,0,1,1]
]

puts "Example 1 Output: #{max_area_of_island(grid1)}"  # Expected: 4
puts "Example 2 Output: #{max_area_of_island(grid2)}"  # Expected: 4
