require 'byebug'

input = []
File.open('2026-12-03/input.txt').each do |line|
  input.push(line.chomp.chars)
end

p input

total_boxes = 0
input.each_with_index do |row, row_index|
    next if row_index == input.count - 1

    row.each_with_index do |item, item_index|
        next unless item == '#'
        next if item_index == row.count - 1

        bigger_index = item_index > row_index ? item_index : row_index
        max = row.count - bigger_index - 1
        (1..max).each do |offset|
            twist_max = row.count
            (0..twist_max).each do |twist|
                if !input[row_index + twist].nil? && 
                   input[row_index + twist][item_index + offset] == '#' &&
                   item_index - twist >= 0 && 
                   input[row_index + offset][item_index - twist] == '#' && 
                   !input[row_index + offset + twist].nil? &&
                   input[row_index + offset + twist][item_index + offset - twist] == '#'
                    
                   
                   total_boxes += 1
                    p '-----------'
                    p "#{item_index}, #{row_index}"
                    p "#{item_index + offset}, #{row_index + twist}"
                    p "#{item_index - twist}, #{row_index + offset}"
                    p "#{item_index + offset - twist}, #{row_index + offset + twist}"
                    p '-----------'
                end
            end
        end
    end
end

p total_boxes

# tree_indexes = []
# input.each_with_index do |row, row_index|
#     row.each_with_index do |item, item_index|
#         tree_indexes.push({x: item_index, y: row_index}) if item == '#'
#     end
# end

# p tree_indexes
# total_boxes = 0

# tree_indexes.each_with_index do |current_tree, current_tree_index|
#     p current_tree
#     potential_xs = []
#     potential_ys = []
#     tree_indexes.each_with_index do |tree_index, index|
#         next if current_tree_index == index
#         next if tree_index[:x] < current_tree[:x]
#         next if tree_index[:y] < current_tree[:y]

#         # byebug
#         if current_tree[:x] == tree_index[:x] && current_tree[:y] != tree_index[:y]
#             potential_ys.push(tree_index)
#         elsif current_tree[:y] == tree_index[:y] && current_tree[:x] != tree_index[:x]
#             potential_xs.push(tree_index)
#         end
#     end
#     p potential_xs
#     p potential_ys

#     tree_indexes.each do |final_tree_index|
#         potential_xs.each do |potx|
#             potential_ys.each do |poty|
#                 # also needs to be a perfect square somehow
#                 if final_tree_index[:x] == potx[:x] && final_tree_index[:y] == poty[:y] && final_tree_index[:x] - current_tree[:x] == final_tree_index[:y] - current_tree[:y]
#                     # byebug
#                     total_boxes += 1 
#                     p "Found! #{final_tree_index}"
#                 end
#             end
#         end
#     end
# end

# p total_boxes