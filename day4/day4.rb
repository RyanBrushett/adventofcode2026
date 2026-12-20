require_relative "../day"

class Day4 < Day
  def part1 = lines.sum { |line| shortest_cycle_length(line) }

  def part2 = shortest_cycle_length(one_big_line)

  private

  def shortest_cycle_length(line)
    chars = line.chars
    (1..line.length).each do |cycle_length|
      cache = {}
      fits = chars.each_with_index.all? do |char, i|
        slot = i % cycle_length
        next true if char == "?"
        cache[slot] ||= char
        cache[slot] == char
      end

      return cycle_length if fits
    end
  end
end

Day4.run if __FILE__ == $PROGRAM_NAME
