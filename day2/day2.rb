require_relative "../day"

class Day2 < Day
  MAIN_PATTERN = "roygbv".freeze

  def part1
    lines.map do |line|
      current_position = 0
      line.each_char.sum do |c|
        target_position = MAIN_PATTERN.index(c)
        delta = target_position - current_position
        current_position = target_position
        (delta - 1) % MAIN_PATTERN.length + 1
      end
    end
  end

  def part2
  end
end

Day2.run if __FILE__ == $PROGRAM_NAME
