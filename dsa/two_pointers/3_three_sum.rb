# ============================================================
# Two Pointers 3: 3Sum
# ============================================================
#
# KEY CONCEPTS:
#   - Sort first: sorting enables the two pointer technique
#     and makes duplicate skipping easy
#   - Outer loop + two pointers: fix one element with outer loop,
#     then use two pointers to find the pair for the remaining sum
#   - Duplicate skipping: after finding a valid triplet, skip
#     duplicate values for both left and right pointers
#   - next if: Ruby's way to skip to the next iteration (like continue)
#   - .sort: returns a new sorted array in Ruby
#
# ============================================================

def three_sum(nums)
  nums.sort!
  result = []

  (0...nums.length - 2).each do |i|
    next if i > 0 && nums[i] == nums[i - 1]  # skip duplicate outer values

    left = i + 1
    right = nums.length - 1

    while left < right
      sum = nums[i] + nums[left] + nums[right]

      if sum == 0
        result << [nums[i], nums[left], nums[right]]
        left  += 1 while left < right && nums[left]  == nums[left - 1]   # skip duplicates
        right -= 1 while left < right && nums[right] == nums[right + 1]  # skip duplicates
        left  += 1
        right -= 1
      elsif sum < 0
        left += 1
      else
        right -= 1
      end
    end
  end

  result
end

puts three_sum([-1,0,1,2,-1,-4]).inspect  # Expected: [[-1,-1,2],[-1,0,1]]
puts three_sum([0,1,1]).inspect           # Expected: []
puts three_sum([0,0,0]).inspect           # Expected: [[0,0,0]]
