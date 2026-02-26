# ============================================================
# Binary Search 3: Find Minimum in Rotated Sorted Array
# ============================================================
#
# KEY CONCEPTS:
#   - Compare mid to right (not left): tells us which half
#     contains the rotation point (where the minimum is)
#   - nums[mid] > nums[right]: mid is in the larger left portion,
#     so minimum must be to the right → left = mid + 1
#   - right = mid (not mid-1): mid itself could be the minimum
#   - Loop ends when left == right: both point to the minimum
#   - left < right (not <=): avoids infinite loop since
#     right = mid (not mid-1) could keep right == left forever
#
# ============================================================

def find_min(nums)
  left = 0
  right = nums.length - 1

  while left < right
    mid = (left + right) / 2

    if nums[mid] > nums[right]
      left = mid + 1   # min is in right half
    else
      right = mid      # min is in left half (mid could be min)
    end
  end

  nums[left]
end

puts find_min([3,4,5,1,2])       # Expected: 1
puts find_min([4,5,6,7,0,1,2])   # Expected: 0
puts find_min([11,13,15,17])     # Expected: 11 (not rotated)
