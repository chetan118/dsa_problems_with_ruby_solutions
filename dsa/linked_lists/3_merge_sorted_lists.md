# Linked Lists 3: Merge Two Sorted Lists

## Problem
Given the heads of two sorted linked lists, merge them into one sorted linked list and return the head.

## Example
**Input:** `1 → 2 → 4` and `1 → 3 → 4`
**Output:** `1 → 1 → 2 → 3 → 4 → 4`

## Approach
Use a dummy head node to simplify edge cases. Compare both lists' current nodes and always attach the smaller one.

## Pseudocode
```
dummy = new node (placeholder)
current = dummy

while list1 != nil AND list2 != nil:
    if list1.val <= list2.val:
        current.next = list1
        list1 = list1.next
    else:
        current.next = list2
        list2 = list2.next
    current = current.next

# attach remaining nodes
current.next = list1 || list2

return dummy.next   # skip the placeholder
```

## Complexity
- **Time:** O(m + n)
- **Space:** O(1)
