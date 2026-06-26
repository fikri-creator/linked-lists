# frozen_string_literal: true

require_relative 'linked_list/node'

# A singly linked list implementation. Nodes are linked via +Node#next_node+
# starting from +@head+ and ending at +nil+.
class LinkedList
  def initialize
    @head = nil
    @tail = nil
  end

  # Adds a new node containing +value+ to the end of the list.
  def append(value)
    new_node = Node.new(value)
    if @head.nil?
      @head = new_node
      @tail = new_node
    else
      @tail.next_node = new_node
      @tail = new_node
    end
  end

  # Adds a new node containing +value+ to the start of the list.
  def prepend(value)
    new_node = Node.new(value, @head)
    @head = new_node
    @tail = new_node if @tail.nil?
  end

  # Total number of nodes in the list.
  def size
    count = 0
    current = @head
    while current
      count += 1
      current = current.next_node
    end
    count
  end

  # Value of the first node, or +nil+ if the list is empty.
  def head
    @head&.value
  end

  # Value of the last node, or +nil+ if the list is empty.
  def tail
    @tail&.value
  end

  # Value of the node at +index+. Returns +nil+ if out of bounds.
  def at(index)
    return nil if index.negative?

    current = @head
    index.times do
      return nil if current.nil?

      current = current.next_node
    end
    current&.value
  end

  # Removes the head node from the list and returns its value.
  # Returns +nil+ when the list is empty.
  def pop
    return nil if @head.nil?

    value = @head.value
    @head = @head.next_node
    @tail = nil if @head.nil?
    value
  end

  # Returns true if any node in the list holds +value+.
  def contains?(value)
    current = @head
    while current
      return true if current.value == value

      current = current.next_node
    end
    false
  end

  # Returns the index of the first node whose value equals +value+,
  # or +nil+ when not found.
  def index(value)
    current = @head
    idx = 0
    while current
      return idx if current.value == value

      current = current.next_node
      idx += 1
    end
    nil
  end

  # String representation: "( value ) -> ( value ) -> ... -> nil".
  # Returns an empty string when the list is empty.
  def to_s
    return '' if @head.nil?

    parts = []
    current = @head
    while current
      parts << "( #{current.value} )"
      current = current.next_node
    end
    parts << 'nil'
    parts.join(' -> ')
  end

  # --- Extra credit -----------------------------------------------------------

  # Inserts nodes with the given +values+ at +index+.
  # Raises +IndexError+ when +index+ is below 0 or above the list size.
  def insert_at(index, *values)
    raise IndexError, "index out of bounds" if index.negative? || index > size
    return if values.empty?

    if index.zero?
      values.reverse_each do |v|
        prepend(v)
      end
      return
    end

    previous = node_at(index - 1)
    values.each do |v|
      previous.next_node = Node.new(v, previous.next_node)
      previous = previous.next_node
      @tail = previous if previous.next_node.nil?
    end
  end

  # Removes the node at +index+.
  # Raises +IndexError+ when +index+ is out of bounds.
  def remove_at(index)
    raise IndexError, "index out of bounds" if index.negative? || index >= size

    if index.zero?
      pop
      return
    end

    previous = node_at(index - 1)
    previous.next_node = previous.next_node.next_node
    @tail = previous if previous.next_node.nil?
  end

  private

  # Returns the Node at +index+, or +nil+ when out of bounds.
  def node_at(index)
    current = @head
    index.times { current = current.next_node }
    current
  end
end