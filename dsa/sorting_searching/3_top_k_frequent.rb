# ============================================================
# Sorting & Searching 3: Top K Frequent Elements
# ============================================================
#
# KEY CONCEPTS:
#   - Hash for frequency count: tally[num] = count
#   - Hash#tally: Ruby built-in that counts occurrences → {1=>3, 2=>2, 3=>1}
#   - sort_by { |k, v| v }: sort hash entries by value (frequency)
#   - last(k): take the last k elements (highest frequencies)
#   - map { |k, v| k }: extract just the keys (the numbers)
#   - Method chaining: Ruby's clean way to build a pipeline
#
# ============================================================

def top_k_frequent(nums, k)
  nums.tally                      # count frequencies: {1=>3, 2=>2, 3=>1}
      .sort_by { |_, freq| freq } # sort by frequency ascending
      .last(k)                    # take top k
      .map { |num, _| num }       # extract just the numbers
end

puts top_k_frequent([1,1,1,2,2,3], 2).inspect  # Expected: [2,1] or [1,2]
puts top_k_frequent([1], 1).inspect             # Expected: [1]
puts top_k_frequent([4,4,4,6,6,2], 2).inspect  # Expected: [6,4] or [4,6]
