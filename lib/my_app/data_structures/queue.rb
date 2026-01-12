# frozen_string_literal: true

module MyApp
  # FIFO Queue data structure with O(1) operations
  class Queue
    def initialize = @items = []
    def enqueue(item) = @items.push(item)
    def dequeue = @items.shift
    def size = @items.size
    def peek = @items.first
    def empty? = @items.empty?
  end
end
