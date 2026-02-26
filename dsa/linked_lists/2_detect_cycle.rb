# ============================================================
# Linked Lists 2: Detect Cycle in Linked List
# ============================================================
#
# KEY CONCEPTS:
#   - Floyd's Cycle Detection (Tortoise & Hare): two pointers
#     at different speeds will ALWAYS meet if a cycle exists
#   - Why they meet: fast gains 1 step on slow per iteration,
#     so in a cycle of length L, they meet within L steps
#   - Guard: check fast AND fast.next before accessing fast.next.next
#     to avoid NoMethodError on nil
#   - equal? vs ==: use == for object identity comparison (same node)
#
# ============================================================

class ListNode
  attr_accessor :val, :next
  def initialize(val = 0)
    @val = val
    @next = nil
  end
end

def has_cycle(head)
  slow = head
  fast = head

  while fast && fast.next
    slow = slow.next        # 1 step
    fast = fast.next.next   # 2 steps
    return true if slow == fast  # they met — cycle exists!
  end

  false  # fast reached end — no cycle
end

# Build list with cycle: 1 → 2 → 3 → 4 → 2 (cycle)
node1 = ListNode.new(1)
node2 = ListNode.new(2)
node3 = ListNode.new(3)
node4 = ListNode.new(4)
node1.next = node2
node2.next = node3
node3.next = node4
node4.next = node2  # cycle back to node2

puts has_cycle(node1)   # Expected: true

# Build list without cycle: 1 → 2 → 3
n1 = ListNode.new(1)
n2 = ListNode.new(2)
n3 = ListNode.new(3)
n1.next = n2
n2.next = n3

puts has_cycle(n1)      # Expected: false
