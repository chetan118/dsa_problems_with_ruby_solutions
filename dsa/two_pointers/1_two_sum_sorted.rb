# ============================================================
# Two Pointers 1: Two Sum II (Sorted Array)
# ============================================================
#
# KEY CONCEPTS:
#   - Two pointers from both ends: only works on SORTED arrays
#   - Converging pointers: left moves right, right moves left
#     until they meet — guarantees O(n) instead of O(n²)
#   - Why it works: if sum is too big, we need a smaller number
#     so move right left. If too small, move left right.
#   - 1-indexed return: problem asks for 1-based indices
#     so we return [left+1, right+1]
#
# ============================================================

def two_sum(numbers, target)
  left = 0
  right = numbers.length - 1

  while left < right
    sum = numbers[left] + numbers[right]
    if sum == target
      return [left + 1, right + 1]  # 1-indexed
    elsif sum < target
      left += 1   # need bigger sum, move left right
    else
      right -= 1  # need smaller sum, move right left
    end
  end
end

puts two_sum([2,7,11,15], 9).inspect   # Expected: [1, 2]
puts two_sum([2,3,4], 6).inspect       # Expected: [1, 3]
puts two_sum([-1,0], -1).inspect       # Expected: [1, 2]
