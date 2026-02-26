# ============================================================
# 5. Pacific Atlantic Water Flow
# ============================================================
#
# KEY CONCEPTS:
#   - Reverse DFS: instead of asking "can [i,j] reach the ocean?",
#     we ask "what cells can the ocean reach?" — same result, much faster
#   - Two visited grids: one for Pacific, one for Atlantic, both
#     are 2D boolean arrays initialized to false
#   - Array.new(rows) { Array.new(cols, false) }: Ruby way to create
#     a 2D grid pre-filled with false values
#   - Uphill flow: since we go backwards from ocean → inland,
#     we move to neighbors with height >= current (reverse of normal flow)
#   - Intersection with &&: a cell is in the result only if
#     pacific[i][j] && atlantic[i][j] are both true
#   - Corner cells like [0,4] and [4,0] belong to BOTH oceans
#     since they sit on two edges simultaneously
#
# ============================================================

def pacific_atlantic(heights)
  rows = heights.length
  cols = heights[0].length

  # Two separate visited grids
  pacific  = Array.new(rows) { Array.new(cols, false) }
  atlantic = Array.new(rows) { Array.new(cols, false) }

  # Seed Pacific — top row and left col
  (0...cols).each { |j| dfs(heights, 0,      j,      pacific,  heights[0][j]) }
  (0...rows).each { |i| dfs(heights, i,      0,      pacific,  heights[i][0]) }

  # Seed Atlantic — bottom row and right col
  (0...cols).each { |j| dfs(heights, rows-1, j,      atlantic, heights[rows-1][j]) }
  (0...rows).each { |i| dfs(heights, i,      cols-1, atlantic, heights[i][cols-1]) }

  # Intersection: cells reachable by both oceans
  result = []
  (0...rows).each do |i|
    (0...cols).each do |j|
      result << [i, j] if pacific[i][j] && atlantic[i][j]
    end
  end

  result
end

def dfs(heights, i, j, visited, prev_height)
  return if i < 0 || i >= heights.length       # out of bounds (rows)
  return if j < 0 || j >= heights[0].length    # out of bounds (cols)
  return if visited[i][j]                      # already visited
  return if heights[i][j] < prev_height        # can't flow backwards (uphill block)

  visited[i][j] = true  # mark as reachable by this ocean

  dfs(heights, i+1, j, visited, heights[i][j])  # down
  dfs(heights, i-1, j, visited, heights[i][j])  # up
  dfs(heights, i, j+1, visited, heights[i][j])  # right
  dfs(heights, i, j-1, visited, heights[i][j])  # left
end

heights = [
  [1,2,2,3,5],
  [3,2,3,4,4],
  [2,4,5,3,1],
  [6,7,1,4,5],
  [5,1,1,2,4]
]

puts "Output: #{pacific_atlantic(heights)}"
# Expected: [[0,4],[1,3],[1,4],[2,2],[3,0],[3,1],[4,0]]
