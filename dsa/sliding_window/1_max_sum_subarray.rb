# ============================================================
# Sliding Window 1: Maximum Sum Subarray of Size K
# ============================================================
#
# KEY CONCEPTS:
#   - Sliding window: instead of recalculating the sum from scratch
#     for every subarray (O(n*k)), slide the window by adding the
#     new right element and removing the old left element O(n)
#   - arr[i - k]: the element that just left the window
#   - [a, b].max: Ruby way to get maximum of two values
#
# ============================================================

def max_sum_subarray(arr, k)
  window_sum = arr[0...k].sum   # sum of first window
  max_sum = window_sum

  (k...arr.length).each do |i|
    window_sum += arr[i]        # add new right element
    window_sum -= arr[i - k]   # remove old left element
    max_sum = [max_sum, window_sum].max
  end

  max_sum
end

puts max_sum_subarray([2, 1, 5, 1, 3, 2], 3)  # Expected: 9
puts max_sum_subarray([1, 4, 2, 10, 2, 3, 1, 0, 20], 4)  # Expected: 24
