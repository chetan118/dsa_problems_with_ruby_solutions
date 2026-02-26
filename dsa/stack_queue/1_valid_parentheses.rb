# ============================================================
# Stack & Queue 1: Valid Parentheses
# ============================================================
#
# KEY CONCEPTS:
#   - Stack (LIFO): Ruby array used as stack with push/pop
#   - Hash map for matching: maps closing → opening bracket
#     for O(1) lookup of expected match
#   - stack.last: peek at top without removing (Ruby has no peek)
#   - stack.empty?: guard against popping an empty stack
#   - Return stack.empty?: all brackets matched if stack is empty
#
# ============================================================

def is_valid(s)
  stack = []
  map = { ')' => '(', '}' => '{', ']' => '[' }

  s.each_char do |char|
    if map.value?(char)          # opening bracket
      stack.push(char)
    else                         # closing bracket
      return false if stack.empty? || stack.last != map[char]
      stack.pop
    end
  end

  stack.empty?
end

puts is_valid("()[]{}")   # Expected: true
puts is_valid("(]")       # Expected: false
puts is_valid("([)]")     # Expected: false
puts is_valid("{[]}")     # Expected: true
