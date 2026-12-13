require_relative "../day"

class Day2 < Day
  MAIN_PATTERN = "roygbv".freeze

  def part1
    lines.map { |line| distance_sum(line) }
  end

  def part2
    lines.map { |line| distance_sum(sort_for_distance(line)) }
  end

  def sort_for_distance(line)
    char_count = line.each_char.tally(Hash.new(0))
    reversed_pattern = MAIN_PATTERN.chars.rotate(1).reverse # starting colour is always index 0 + 1
    reversed_pattern.map { |c| c * char_count[c] }.join
  end

  def distance_sum(line)
    current_position = 0
    line.each_char.sum do |c|
      target_position = MAIN_PATTERN.index(c)
      delta = target_position - current_position
      current_position = target_position
      (delta - 1) % MAIN_PATTERN.length + 1
    end
  end
end

Day2.run if __FILE__ == $PROGRAM_NAME
