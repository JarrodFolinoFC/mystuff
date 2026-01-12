# frozen_string_literal: true

module MyApp
  # Double-ended queue (Deque) data structure with O(1) operations
  #
  # A data structure that allows insertion and deletion at both ends.
  # Combines functionality of both stack and queue.
  class Deque
    # Creates a new empty deque
    def initialize
      @items = []
    end

    # Adds an item to the front of the deque
    #
    # @param item [Object] the item to add
    # @return [Object] the added item
    def push_front(item)
      @items.unshift(item)
      item
    end
    alias prepend push_front

    # Adds an item to the back of the deque
    #
    # @param item [Object] the item to add
    # @return [Object] the added item
    def push_back(item)
      @items.push(item)
      item
    end
    alias append push_back

    # Removes and returns the item from the front of the deque
    #
    # @return [Object, nil] the removed item, or nil if deque is empty
    def pop_front
      @items.shift
    end
    alias shift pop_front

    # Removes and returns the item from the back of the deque
    #
    # @return [Object, nil] the removed item, or nil if deque is empty
    def pop_back
      @items.pop
    end
    alias pop pop_back

    # Returns the item at the front without removing it
    #
    # @return [Object, nil] the front item, or nil if deque is empty
    def peek_front
      @items.first
    end
    alias first peek_front

    # Returns the item at the back without removing it
    #
    # @return [Object, nil] the back item, or nil if deque is empty
    def peek_back
      @items.last
    end
    alias last peek_back

    # Returns the number of items in the deque
    #
    # @return [Integer] the size of the deque
    def size
      @items.size
    end

    # Checks if the deque is empty
    #
    # @return [Boolean] true if the deque is empty, false otherwise
    def empty?
      @items.empty?
    end

    # Converts the deque to an array
    #
    # @return [Array] an array containing all items from front to back
    def to_a
      @items.dup
    end
  end
end
