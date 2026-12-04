require 'byebug'

@color_options = 'roygbv'.chars

def find_solution(colors)
    # p colors
    solution = []
    colors.each_with_index do |color, color_index|
        solution.push(color)
        extra_loop = (colors.count - solution.count) % solution.count > 0 ? 1 : 0
        loops = ((colors.count - solution.count) / solution.count) + extra_loop
        found = false
        (1..loops).each do |loop|
            start = (color_index + 1) * loop
            # p "#{start}, #{solution.count}"
            # byebug
            if solution.first(colors[start, solution.count].count) == colors[start, solution.count]
                # p 'found!'
                found = true
                # p solution
            else
                found = false
                break
            end
        end

        break if found
    end

    solution
end

colors = ''
File.open('2026-12-04/input.txt').each do |line|
  colors += line.chomp
end
colors = colors.chars
p colors

total = 0
if colors.include?('?')
      unknowns = colors.count('?')

      lowest_count = nil
      @color_options.repeated_permutation(unknowns).map do |combo|
        queue = combo.dup
        temp = find_solution(colors.map { |item| item == '?' ? queue.shift : item }).count
        if lowest_count.nil? || temp < lowest_count
            lowest_count = temp
            print '.' 
            print lowest_count
            print '.'
        end
      end

      p lowest_count
      total += lowest_count
  else
    temp = find_solution(colors).count
    p temp
    total += temp
  end

p "total = #{total}"