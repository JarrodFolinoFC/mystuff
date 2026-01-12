# frozen_string_literal: true

module MyApp
  # Singly linked list data structure
  class LinkedList
    Node = Struct.new(:value, :next_node)

    attr_reader :head, :tail, :size

    def initialize
      @head = nil
      @tail = nil
      @size = 0
    end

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

    def prepend(value)
      node = Node.new(value, @head)
      @head = node
      @tail = node if @tail.nil?
      @size += 1
      value
    end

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

    def find(value)
      current = @head
      while current
        return current.value if current.value == value

        current = current.next_node
      end
      nil
    end

    def empty? = @head.nil?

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
