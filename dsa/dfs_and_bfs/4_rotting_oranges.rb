# ============================================================
# 4. Rotting Oranges
# ============================================================
#
# KEY CONCEPTS:
#   - BFS (Breadth-First Search): unlike DFS which goes deep,
#     BFS processes level by level — perfect for "minimum time" problems
#   - Queue: implemented with a Ruby array using:
#       queue << item   → push to back  (enqueue)
#       queue.shift     → pop from front (dequeue)  FIFO order
#   - Multi-source BFS: seed the queue with ALL rotten oranges at once
#     so they all spread simultaneously (not one at a time)
#   - Level-by-level processing: `queue.length.times do` ensures we
#     process exactly one "minute" worth of oranges per loop iteration
#   - i, j = queue.shift → parallel assignment / destructuring
#   - directions array: clean way to iterate over 4 neighbors
#   - until vs while: `until queue.empty?` = `while !queue.empty?`
#   - unless: `unless condition` = `if !condition`
#
# ============================================================

def oranges_rotting(grid)
  rows = grid.length
  cols = grid[0].length
  queue = []
  fresh = 0

  # Step 1: find all rotten oranges and count fresh ones
  grid.each_with_index do |row, i|
    row.each_with_index do |cell, j|
      if cell == 2
        queue << [i, j]   # seed queue with all rotten oranges
      elsif cell == 1
        fresh += 1
      end
    end
  end

  # Edge case: no fresh oranges to rot
  return 0 if fresh == 0

  directions = [[1,0], [-1,0], [0,1], [0,-1]]
  minutes = 0

  # Step 2: BFS level by level (each level = 1 minute)
  until queue.empty?
    minutes += 1
    queue.length.times do          # process only THIS minute's oranges
      i, j = queue.shift           # dequeue: destructure [i, j]
      directions.each do |di, dj|
        ni, nj = i + di, j + dj
        next if ni < 0 || ni >= rows   # out of bounds
        next if nj < 0 || nj >= cols   # out of bounds
        next if grid[ni][nj] != 1      # not a fresh orange

        grid[ni][nj] = 2   # rot it
        fresh -= 1
        queue << [ni, nj]  # enqueue newly rotten orange
      end
    end
  end

  # minutes - 1 because we incremented once after the last batch
  fresh == 0 ? minutes - 1 : -1
end

# Example 1 - Output: 4
grid1 = [[2,1,1],[1,1,0],[0,1,1]]

# Example 2 - Output: -1
grid2 = [[2,1,1],[0,1,0],[1,0,1]]

# Example 3 - Output: 0
grid3 = [[0,2]]

puts "Example 1 Output: #{oranges_rotting(grid1)}"
puts "Example 2 Output: #{oranges_rotting(grid2)}"
puts "Example 3 Output: #{oranges_rotting(grid3)}"
