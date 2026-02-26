# Linked Lists 1: Reverse a Linked List

## Problem
Given the head of a singly linked list, reverse the list and return the new head.

## Example
**Input:** `1 → 2 → 3 → 4 → 5`
**Output:** `5 → 4 → 3 → 2 → 1`

## Approach
Iterate through the list, reversing each pointer. Use three pointers: prev, current, next.

## Pseudocode
```
prev = nil
current = head

while current != nil:
    next_node = current.next   # save next
    current.next = prev        # reverse pointer
    prev = current             # move prev forward
    current = next_node        # move current forward

return prev   # prev is the new head
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
