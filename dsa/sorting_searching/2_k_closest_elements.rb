# ============================================================
# Sorting & Searching 2: Find K Closest Elements
# ============================================================
#
# KEY CONCEPTS:
#   - Binary search on window position: instead of searching
#     for a value, search for the best starting index of a k-window
#   - right = arr.length - k: the window of size k can start
#     at most at this index (to fit within the array)
#   - Comparison x - arr[mid] vs arr[mid+k] - x:
#       left distance vs right distance of the window
#       if left is farther → shift window right (left = mid + 1)
#   - arr[left...left+k]: exclusive range slice of size k
#
# ============================================================

def find_closest_elements(arr, k, x)
  left = 0
  right = arr.length - k  # rightmost valid start of a k-window

  while left < right
    mid = (left + right) / 2

    if x - arr[mid] > arr[mid + k] - x
      left = mid + 1   # right side of window is closer to x
    else
      right = mid      # left side is closer or equal
    end
  end

  arr[left...left + k]
end

puts find_closest_elements([1,2,3,4,5], 4, 3).inspect   # Expected: [1,2,3,4]
puts find_closest_elements([1,2,3,4,5], 4, -1).inspect  # Expected: [1,2,3,4]
puts find_closest_elements([1,2,3,4,5], 4, 10).inspect  # Expected: [2,3,4,5]
