# ============================================================
# Two Pointers 2: Container With Most Water
# ============================================================
#
# KEY CONCEPTS:
#   - Area formula: min(left_height, right_height) * (right - left)
#     width shrinks as pointers converge, so maximize height
#   - Greedy pointer move: always move the SHORTER line inward
#     because moving the taller one can never increase area
#     (width decreases AND height is still limited by the shorter)
#   - [a, b].min: Ruby way to get minimum of two values
#
# ============================================================

def max_area(height)
  left = 0
  right = height.length - 1
  max_water = 0

  while left < right
    h = [height[left], height[right]].min
    w = right - left
    max_water = [max_water, h * w].max

    if height[left] < height[right]
      left += 1   # move shorter line inward
    else
      right -= 1
    end
  end

  max_water
end

puts max_area([1,8,6,2,5,4,8,3,7])  # Expected: 49
puts max_area([1,1])                 # Expected: 1
