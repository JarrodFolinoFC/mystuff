# frozen_string_literal: true

module MyApp
  # Doubly linked list data structure
  #
  # A linked list where each node has references to both the next and previous nodes.
  # Supports O(1) prepend, append, and bidirectional traversal. Delete is O(n).
  class DoublyLinkedList
    # Node structure with value and references to next and previous nodes
    Node = Struct.new(:value, :next_node, :prev_node)

    # @return [Node, nil] the first node in the list
    attr_reader :head

    # @return [Node, nil] the last node in the list
    attr_reader :tail

    # @return [Integer] the number of nodes in the list
    attr_reader :size

    # Creates a new empty doubly linked list
    def initialize
      @head = nil
      @tail = nil
      @size = 0
    end

    # Adds a value to the end of the list
    #
    # @param value [Object] the value to append
    # @return [Object] the appended value
    def append(value)
      node = Node.new(value)
      if @head.nil?
        @head = node
      else
        node.prev_node = @tail
        @tail.next_node = node
      end
      @tail = node
      @size += 1
      value
    end

    # Adds a value to the beginning of the list
    #
    # @param value [Object] the value to prepend
    # @return [Object] the prepended value
    # rubocop:disable Metrics/MethodLength
    def prepend(value)
      node = Node.new(value)
      if @head.nil?
        @head = node
        @tail = node
      else
        node.next_node = @head
        @head.prev_node = node
        @head = node
      end
      @size += 1
      value
    end
    # rubocop:enable Metrics/MethodLength

    # Deletes the first occurrence of a value from the list
    #
    # @param value [Object] the value to delete
    # @return [Object, nil] the deleted value, or nil if not found
    # rubocop:disable Metrics/MethodLength
    def delete(value)
      return nil if @head.nil?

      current = @head
      while current
        if current.value == value
          # Update previous node's next pointer
          if current.prev_node
            current.prev_node.next_node = current.next_node
          else
            @head = current.next_node
          end

          # Update next node's previous pointer
          if current.next_node
            current.next_node.prev_node = current.prev_node
          else
            @tail = current.prev_node
          end

          @size -= 1
          return value
        end
        current = current.next_node
      end
      nil
    end
    # rubocop:enable Metrics/MethodLength

    # Searches for a value in the list
    #
    # @param value [Object] the value to find
    # @return [Object, nil] the found value, or nil if not found
    def find(value)
      current = @head
      while current
        return current.value if current.value == value

        current = current.next_node
      end
      nil
    end

    # Checks if the list is empty
    #
    # @return [Boolean] true if the list is empty, false otherwise
    def empty? = @head.nil?

    # Converts the list to an array (forward direction)
    #
    # @return [Array] an array containing all values from head to tail
    def to_a
      result = []
      current = @head
      while current
        result << current.value
        current = current.next_node
      end
      result
    end

    # Converts the list to an array in reverse order
    #
    # @return [Array] an array containing all values from tail to head
    def to_a_reverse
      result = []
      current = @tail
      while current
        result << current.value
        current = current.prev_node
      end
      result
    end
  end
end
