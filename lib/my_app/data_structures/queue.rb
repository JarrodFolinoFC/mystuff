# frozen_string_literal: true

module MyApp
  # FIFO Queue data structure with O(1) operations
  #
  # A First-In-First-Out (FIFO) data structure where elements are added
  # at the rear and removed from the front.
  class Queue
    # Creates a new empty queue
    def initialize = @items = []

    # Adds an item to the rear of the queue
    #
    # @param item [Object] the item to enqueue
    # @return [Array] the underlying array
    def enqueue(item) = @items.push(item)

    # Removes and returns the item from the front of the queue
    #
    # @return [Object, nil] the dequeued item, or nil if queue is empty
    def dequeue = @items.shift

    # Returns the number of items in the queue
    #
    # @return [Integer] the size of the queue
    def size = @items.size

    # Returns the item at the front without removing it
    #
    # @return [Object, nil] the front item, or nil if queue is empty
    def peek = @items.first

    # Checks if the queue is empty
    #
    # @return [Boolean] true if the queue is empty, false otherwise
    def empty? = @items.empty?
  end
end
