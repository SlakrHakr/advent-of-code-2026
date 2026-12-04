require 'byebug'

@pattern = 'roygbv'.chars

def calculate_distance(instructions)
    pattern_spot = 0
    instruction_spot = 0
    distance = 0
    loop do
        # byebug
        distance += 1
        next_pattern_spot = pattern_spot == @pattern.count - 1 ? 0 : pattern_spot + 1
        instruction_spot = @pattern[next_pattern_spot] == instructions[instruction_spot] ? instruction_spot + 1 : instruction_spot
        break if instruction_spot == instructions.count
        pattern_spot = next_pattern_spot 
    end

    distance
end

def optimize_distance(instructions)
    input = {}
    instructions.each do |instruction|
        input[instruction] = input[instruction].nil? ? 1 : input[instruction] + 1
    end
    
    pattern_spot = 0
    new_instructions = []
    loop do
        # byebug
        if input[@pattern[pattern_spot]].nil?
            pattern_spot = pattern_spot == 0 ? @pattern.count - 1 : pattern_spot - 1
        else
            new_instructions.push(@pattern[pattern_spot])
            input[@pattern[pattern_spot]] = input[@pattern[pattern_spot]] == 1 ? nil : input[@pattern[pattern_spot]] - 1
        end

        break if input.values.map{ |item| item.nil? ? 0 : item }.reduce(:+) == 0
    end

    p new_instructions
    new_instructions
end

File.open('2026-12-02/input.txt').each do |line|
    instructions =  line.chars
    p calculate_distance(instructions)
    p calculate_distance(optimize_distance(instructions))
end