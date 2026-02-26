# ============================================================
# Sorting & Searching 1: Merge Sort
# ============================================================
#
# KEY CONCEPTS:
#   - Divide and conquer: split problem in half recursively
#     until trivially sorted (single element)
#   - Merge step: combine two sorted arrays into one sorted array
#   - arr[0...mid]: exclusive range (not including mid)
#   - arr[mid..]: inclusive range from mid to end
#   - left.shift: removes and returns first element (like dequeue)
#   - result + left + right: append whichever array still has elements
#   - Stable sort: equal elements preserve their original order
#
# ============================================================

def merge_sort(arr)
  return arr if arr.length <= 1  # base case: already sorted

  mid   = arr.length / 2
  left  = merge_sort(arr[0...mid])  # sort left half
  right = merge_sort(arr[mid..])    # sort right half

  merge(left, right)
end

def merge(left, right)
  result = []

  until left.empty? || right.empty?
    if left[0] <= right[0]
      result << left.shift   # take from left
    else
      result << right.shift  # take from right
    end
  end

  result + left + right  # append any remaining elements
end

puts merge_sort([38, 27, 43, 3, 9, 82, 10]).inspect  # Expected: [3,9,10,27,38,43,82]
puts merge_sort([5, 1, 4, 2, 8]).inspect             # Expected: [1,2,4,5,8]
puts merge_sort([1]).inspect                          # Expected: [1]
