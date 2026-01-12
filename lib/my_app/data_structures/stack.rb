# frozen_string_literal: true

module MyApp
  # Stack data structure with O(1) operations
  #
  # A Last-In-First-Out (LIFO) data structure where elements are added
  # and removed from the same end (top of the stack).
  class Stack
    # Creates a new empty stack
    def initialize = @items = []

    # Pushes an item onto the top of the stack
    #
    # @param item [Object] the item to push
    # @return [Array] the underlying array
    def push!(item) = @items.push(item)

    # Removes and returns the item from the top of the stack
    #
    # @return [Object, nil] the popped item, or nil if stack is empty
    def pop! = @items.pop

    # Returns the number of items in the stack
    #
    # @return [Integer] the size of the stack
    def size = @items.size

    # Returns the item at the top without removing it
    #
    # @return [Object, nil] the top item, or nil if stack is empty
    def peek = @items.last

    # Checks if the stack is empty
    #
    # @return [Boolean] true if the stack is empty, false otherwise
    def empty? = @items.empty?
  end
end
