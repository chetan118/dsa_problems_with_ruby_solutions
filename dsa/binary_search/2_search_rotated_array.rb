# ============================================================
# Binary Search 2: Search in Rotated Sorted Array
# ============================================================
#
# KEY CONCEPTS:
#   - Key insight: even after rotation, ONE half is always
#     normally sorted — use this to decide which half to search
#   - Left half sorted check: nums[left] <= nums[mid]
#   - Target in left half: nums[left] <= target < nums[mid]
#   - Target in right half: nums[mid] < target <= nums[right]
#   - Same binary search skeleton, just smarter half selection
#
# ============================================================

def search(nums, target)
  left = 0
  right = nums.length - 1

  while left <= right
    mid = (left + right) / 2
    return mid if nums[mid] == target

    if nums[left] <= nums[mid]  # left half is sorted
      if nums[left] <= target && target < nums[mid]
        right = mid - 1  # target in left half
      else
        left = mid + 1   # target in right half
      end
    else                        # right half is sorted
      if nums[mid] < target && target <= nums[right]
        left = mid + 1   # target in right half
      else
        right = mid - 1  # target in left half
      end
    end
  end

  -1
end

puts search([4,5,6,7,0,1,2], 0)  # Expected: 4
puts search([4,5,6,7,0,1,2], 3)  # Expected: -1
puts search([1], 0)               # Expected: -1
