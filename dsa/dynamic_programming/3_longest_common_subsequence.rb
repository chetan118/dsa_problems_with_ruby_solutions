# ============================================================
# Dynamic Programming 3: Longest Common Subsequence
# ============================================================
#
# KEY CONCEPTS:
#   - 2D DP table: dp[i][j] represents the answer for substrings
#     text1[0..i-1] and text2[0..j-1]
#   - Extra row/col of zeros: padding for base case (empty string)
#     so we don't need special handling for i=0 or j=0
#   - Two cases:
#       characters match → extend the diagonal dp[i-1][j-1]
#       no match → take best of skipping one character from either string
#   - Array.new(m+1) { Array.new(n+1, 0) }: 2D array of zeros
#
# ============================================================

def longest_common_subsequence(text1, text2)
  m = text1.length
  n = text2.length
  dp = Array.new(m + 1) { Array.new(n + 1, 0) }

  (1..m).each do |i|
    (1..n).each do |j|
      if text1[i - 1] == text2[j - 1]
        dp[i][j] = dp[i-1][j-1] + 1          # characters match
      else
        dp[i][j] = [dp[i-1][j], dp[i][j-1]].max  # skip one character
      end
    end
  end

  dp[m][n]
end

puts longest_common_subsequence("abcde", "ace")   # Expected: 3
puts longest_common_subsequence("abc", "abc")     # Expected: 3
puts longest_common_subsequence("abc", "def")     # Expected: 0
