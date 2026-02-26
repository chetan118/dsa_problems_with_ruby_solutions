# ============================================================
# Sliding Window 3: Minimum Size Subarray Sum
# ============================================================
#
# KEY CONCEPTS:
#   - Shrinking window with while loop: once condition is met,
#     keep shrinking from left to find the minimum valid window
#   - Float::INFINITY: Ruby's way to represent infinity,
#     useful as an initial value when finding minimums
#   - Nested loop is still O(n): each element is added once
#     and removed at most once — total 2n operations
#   - Ternary operator: condition ? value_if_true : value_if_false
#
# ============================================================

def min_sub_array_len(target, nums)
  left = 0
  window_sum = 0
  min_len = Float::INFINITY

  nums.each_with_index do |num, right|
    window_sum += num   # expand window

    while window_sum >= target
      min_len = [min_len, right - left + 1].min
      window_sum -= nums[left]   # shrink window
      left += 1
    end
  end

  min_len == Float::INFINITY ? 0 : min_len
end

puts min_sub_array_len(7, [2,3,1,2,4,3])  # Expected: 2
puts min_sub_array_len(4, [1,4,4])         # Expected: 1
puts min_sub_array_len(11, [1,1,1,1,1])   # Expected: 0
