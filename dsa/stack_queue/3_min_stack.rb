# ============================================================
# Stack & Queue 3: Min Stack
# ============================================================
#
# KEY CONCEPTS:
#   - Two stacks: main stack for values, min_stack tracks
#     the minimum at every point in time
#   - Why min_stack works: each entry in min_stack records
#     "what is the min when THIS element is on top"
#   - Sync pop: when the top of main stack == top of min_stack,
#     the minimum is about to be removed, so pop both
#   - Class with initialize: Ruby's constructor method
#   - attr_reader vs methods: defined explicit methods here
#     to match the problem interface
#
# ============================================================

class MinStack
  def initialize
    @stack = []
    @min_stack = []
  end

  def push(val)
    @stack.push(val)
    # push to min_stack if it's empty or val is new minimum
    if @min_stack.empty? || val <= @min_stack.last
      @min_stack.push(val)
    end
  end

  def pop
    if @stack.last == @min_stack.last
      @min_stack.pop   # removing current minimum
    end
    @stack.pop
  end

  def top
    @stack.last
  end

  def get_min
    @min_stack.last
  end
end

stack = MinStack.new
stack.push(-2)
stack.push(0)
stack.push(-3)
puts stack.get_min  # Expected: -3
stack.pop
puts stack.top      # Expected: 0
puts stack.get_min  # Expected: -2
