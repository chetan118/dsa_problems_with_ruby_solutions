# Stack & Queue 1: Valid Parentheses

## Problem
Given a string with characters `(`, `)`, `{`, `}`, `[`, `]`, determine if the input string is valid. A string is valid if every open bracket is closed by the same type in the correct order.

## Examples
**Input:** `"()[]{}"` → **Output:** `true`
**Input:** `"(]"` → **Output:** `false`
**Input:** `"([)]"` → **Output:** `false`

## Approach
Use a stack. Push open brackets. When a closing bracket appears, check if it matches the top of the stack.

## Pseudocode
```
stack = []
map = { ')' => '(', '}' => '{', ']' => '[' }

for each char in string:
    if char is opening bracket: stack.push(char)
    else:
        if stack is empty OR stack.top != map[char]: return false
        stack.pop

return stack.empty?
```

## Complexity
- **Time:** O(n)
- **Space:** O(n)
