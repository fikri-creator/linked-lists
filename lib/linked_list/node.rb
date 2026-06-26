# frozen_string_literal: true

# A single node in the linked list. Holds a value and a pointer to the
# next node in the chain (or +nil+ if it is the tail).
class Node
  attr_accessor :value, :next_node

  def initialize(value = nil, next_node = nil)
    @value = value
    @next_node = next_node
  end
end