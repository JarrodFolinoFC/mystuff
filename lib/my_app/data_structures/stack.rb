# frozen_string_literal: true

module MyApp
  # Stack data structure with O(1) operations
  class Stack
    def initialize = @items = []
    def push!(item) = @items.push(item)
    def pop! = @items.pop
    def size = @items.size
    def peek = @items.last
    def empty? = @items.empty?
  end
end
