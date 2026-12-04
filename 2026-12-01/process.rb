require 'byebug'

input = {}
File.open('2026-12-01/input.txt').each do |line|
  # byebug
  input[line.chomp] = input[line.chomp].nil? ? 1 : input[line.chomp] + 1
end
sorted = input.sort_by { |key, value| value }
most = sorted.last(3)

puts most.to_h.keys.map { |key| key.to_i }.reduce(:*)

least = sorted.first(3)
puts least.to_h.keys.map { |key| key.to_i }.reduce(:*)
