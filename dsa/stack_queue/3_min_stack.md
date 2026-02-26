# Stack & Queue 3: Min Stack

## Problem
Design a stack that supports `push`, `pop`, `top`, and `get_min` — all in **O(1)** time.

## Example
```
stack = MinStack.new
stack.push(-2)
stack.push(0)
stack.push(-3)
stack.get_min  # → -3
stack.pop
stack.top      # → 0
stack.get_min  # → -2
```

## Approach
Use two stacks — one for actual values, one to track the current minimum at each state. Push to min_stack only when the new value is <= current min.

## Pseudocode
```
stack = []
min_stack = []

push(val):
    stack.push(val)
    if min_stack empty OR val <= min_stack.top:
        min_stack.push(val)

pop():
    if stack.top == min_stack.top:
        min_stack.pop
    stack.pop

top():    return stack.top
get_min(): return min_stack.top
```

## Complexity
- **Time:** O(1) for all operations
- **Space:** O(n)
