# ============================================================
# Linked Lists 1: Reverse a Linked List
# ============================================================
#
# KEY CONCEPTS:
#   - Node class: define a linked list node with val and next
#   - Three pointer technique: prev, current, next_node
#     to reverse one pointer at a time without losing the list
#   - Save next before reversing: current.next = prev would
#     lose the rest of the list without saving next_node first
#   - prev becomes new head: when current is nil, prev points
#     to the last node (which is now the first)
#   - Struct or Class: Ruby uses `class` to define a node
#
# ============================================================

class ListNode
  attr_accessor :val, :next
  def initialize(val = 0, next_node = nil)
    @val = val
    @next = next_node
  end
end

def reverse_list(head)
  prev = nil
  current = head

  while current
    next_node = current.next   # save next before overwriting
    current.next = prev        # reverse the pointer
    prev = current             # move prev forward
    current = next_node        # move current forward
  end

  prev  # new head
end

# Helper: build list from array
def build_list(arr)
  return nil if arr.empty?
  head = ListNode.new(arr[0])
  current = head
  arr[1..].each { |val| current.next = ListNode.new(val); current = current.next }
  head
end

# Helper: print list
def print_list(head)
  result = []
  while head
    result << head.val
    head = head.next
  end
  puts result.join(" → ")
end

list = build_list([1, 2, 3, 4, 5])
print_list(list)                    # 1 → 2 → 3 → 4 → 5
print_list(reverse_list(list))      # 5 → 4 → 3 → 2 → 1
