# ============================================================
# Linked Lists 3: Merge Two Sorted Lists
# ============================================================
#
# KEY CONCEPTS:
#   - Dummy head node: a placeholder node at the start removes
#     the need to special-case an empty result list
#   - current pointer: tracks where to attach the next node
#   - list1 || list2: Ruby's OR — returns list1 if truthy,
#     otherwise list2. Cleanly attaches whichever list remains.
#   - dummy.next: skip the placeholder and return the real head
#
# ============================================================

class ListNode
  attr_accessor :val, :next
  def initialize(val = 0, next_node = nil)
    @val = val
    @next = next_node
  end
end

def merge_two_lists(list1, list2)
  dummy = ListNode.new(0)   # placeholder node
  current = dummy

  while list1 && list2
    if list1.val <= list2.val
      current.next = list1
      list1 = list1.next
    else
      current.next = list2
      list2 = list2.next
    end
    current = current.next
  end

  current.next = list1 || list2  # attach remaining nodes

  dummy.next  # return real head (skip placeholder)
end

# Helper methods
def build_list(arr)
  return nil if arr.empty?
  head = ListNode.new(arr[0])
  cur = head
  arr[1..].each { |v| cur.next = ListNode.new(v); cur = cur.next }
  head
end

def print_list(head)
  result = []
  while head; result << head.val; head = head.next; end
  puts result.join(" → ")
end

l1 = build_list([1, 2, 4])
l2 = build_list([1, 3, 4])
print_list(merge_two_lists(l1, l2))  # Expected: 1 → 1 → 2 → 3 → 4 → 4
