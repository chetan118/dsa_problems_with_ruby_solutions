# ============================================================
# Sliding Window 2: Longest Substring Without Repeating Characters
# ============================================================
#
# KEY CONCEPTS:
#   - Variable size sliding window: window grows and shrinks
#     dynamically unlike fixed-size windows
#   - Hash as lookup: char_index stores the last seen index
#     of each character for O(1) lookup
#   - left pointer jump: when duplicate found, jump left pointer
#     directly to char_index[char] + 1 (not just left += 1)
#   - right - left + 1: current window size formula
#   - s.chars: splits string into array of characters in Ruby
#
# ============================================================

def length_of_longest_substring(s)
  left = 0
  max_len = 0
  char_index = {}

  s.chars.each_with_index do |char, right|
    if char_index.key?(char) && char_index[char] >= left
      left = char_index[char] + 1  # shrink window past the duplicate
    end
    char_index[char] = right
    max_len = [max_len, right - left + 1].max
  end

  max_len
end

puts length_of_longest_substring("abcabcbb")  # Expected: 3
puts length_of_longest_substring("bbbbb")     # Expected: 1
puts length_of_longest_substring("pwwkew")    # Expected: 3
