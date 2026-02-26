# ============================================================
# Binary Search 1: Classic Binary Search
# ============================================================
#
# KEY CONCEPTS:
#   - Divide and conquer: each iteration eliminates HALF the
#     remaining search space → O(log n) instead of O(n)
#   - mid = (left + right) / 2: integer division in Ruby
#   - left <= right: use <= not < to handle single element arrays
#   - left = mid + 1: not mid, to avoid infinite loop when
#     left == right and nums[mid] != target
#
# ============================================================

def search(nums, target)
  left = 0
  right = nums.length - 1

  while left <= right
    mid = (left + right) / 2

    if nums[mid] == target
      return mid
    elsif nums[mid] < target
      left = mid + 1   # target is in right half
    else
      right = mid - 1  # target is in left half
    end
  end

  -1  # not found
end

puts search([-1,0,3,5,9,12], 9)   # Expected: 4
puts search([-1,0,3,5,9,12], 2)   # Expected: -1
puts search([5], 5)                # Expected: 0
