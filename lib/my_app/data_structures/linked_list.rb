# frozen_string_literal: true

module MyApp
  # Singly linked list data structure
  #
  # A linked list where each node points to the next node in the sequence.
  # Supports O(1) prepend and append operations, and O(n) search and delete.
  class LinkedList
    # Node structure containing a value and reference to the next node
    Node = Struct.new(:value, :next_node)

    # @return [Node, nil] the first node in the list
    attr_reader :head

    # @return [Node, nil] the last node in the list
    attr_reader :tail

    # @return [Integer] the number of nodes in the list
    attr_reader :size

    # Creates a new empty linked list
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
        @tail.next_node = node
        @tail = node
      end
      @tail = node
      @size += 1
      value
    end

    # Adds a value to the beginning of the list
    #
    # @param value [Object] the value to prepend
    # @return [Object] the prepended value
    def prepend(value)
      node = Node.new(value, @head)
      @head = node
      @tail = node if @tail.nil?
      @size += 1
      value
    end

    # Deletes the first occurrence of a value from the list
    #
    # @param value [Object] the value to delete
    # @return [Object, nil] the deleted value, or nil if not found
    # rubocop:disable Metrics/AbcSize, Metrics/MethodLength
    def delete(value)
      return nil if @head.nil?

      if @head.value == value
        @head = @head.next_node
        @tail = nil if @head.nil?
        @size -= 1
        return value
      end

      current = @head
      while current.next_node
        if current.next_node.value == value
          current.next_node = current.next_node.next_node
          @tail = current if current.next_node.nil?
          @size -= 1
          return value
        end
        current = current.next_node
      end
      nil
    end
    # rubocop:enable Metrics/AbcSize, Metrics/MethodLength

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

    # Converts the list to an array
    #
    # @return [Array] an array containing all values in order
    def to_a
      result = []
      current = @head
      while current
        result << current.value
        current = current.next_node
      end
      result
    end
  end
end
