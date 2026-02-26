# Linked Lists 2: Detect Cycle in Linked List

## Problem
Given the head of a linked list, determine if it has a cycle (a node's next pointer points back to a previous node).

## Example
**Input:** `1 → 2 → 3 → 4 → 2` (cycle back to node 2)
**Output:** `true`

## Approach
Floyd's Cycle Detection (Tortoise and Hare). Use two pointers — slow moves 1 step, fast moves 2 steps. If there's a cycle, they will eventually meet.

## Pseudocode
```
slow = head
fast = head

while fast != nil AND fast.next != nil:
    slow = slow.next        # move 1 step
    fast = fast.next.next   # move 2 steps
    if slow == fast: return true   # cycle detected

return false
```

## Complexity
- **Time:** O(n)
- **Space:** O(1)
