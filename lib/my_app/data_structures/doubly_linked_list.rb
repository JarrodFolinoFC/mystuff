# frozen_string_literal: true

module MyApp
  # Doubly linked list data structure
  class DoublyLinkedList
    Node = Struct.new(:value, :next_node, :prev_node)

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
        node.prev_node = @tail
        @tail.next_node = node
      end
      @tail = node
      @size += 1
      value
    end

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
