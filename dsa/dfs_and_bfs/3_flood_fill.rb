# ============================================================
# 3. Flood Fill
# ============================================================
#
# KEY CONCEPTS:
#   - Extra DFS parameters: unlike previous problems, we pass
#     `original` and `color` through every DFS call so we know
#     what color to replace and what to replace it with
#   - Edge case guard: if original == color, return early to
#     avoid infinite recursion (we'd never stop filling)
#   - Stop condition changed: instead of checking for "0"/water,
#     we stop when the cell color != original_color
#   - `each { |row| puts row.inspect }` — Ruby way to print a 2D array
#
# ============================================================

def flood_fill(image, sr, sc, color)
  original = image[sr][sc]
  return image if original == color  # edge case: same color, nothing to do

  dfs(image, sr, sc, original, color)
  image
end

def dfs(image, i, j, original, color)
  return if i < 0 || i >= image.length      # out of bounds (rows)
  return if j < 0 || j >= image[0].length   # out of bounds (cols)
  return if image[i][j] != original         # different color, stop here

  image[i][j] = color  # fill with new color

  dfs(image, i+1, j, original, color)  # down
  dfs(image, i-1, j, original, color)  # up
  dfs(image, i, j+1, original, color)  # right
  dfs(image, i, j-1, original, color)  # left
end

# Example 1
image1 = [
  [1,1,1],
  [1,1,0],
  [1,0,1]
]
result1 = flood_fill(image1, 1, 1, 2)
puts "Example 1 Output:"
result1.each { |row| puts row.inspect }

# Example 2 - edge case: same color
image2 = [
  [0,0,0],
  [0,1,1],
  [0,0,0]
]
result2 = flood_fill(image2, 1, 1, 1)
puts "\nExample 2 Output (same color, no change):"
result2.each { |row| puts row.inspect }
