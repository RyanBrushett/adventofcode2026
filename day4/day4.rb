require_relative "../day"

class Day4 < Day
  def part1
    lines.sum do |line|
      chars = line.chars
      instruction_length = 1
      while instruction_length <= line.length
        done = (0...instruction_length).all? do |slot|
          letters = letters_for_slot(chars, instruction_length, slot)
          letters = remove(letters, "?")
          letters.all?(letters.first)
        end
        break if done
        instruction_length += 1
      end
      instruction_length
    end
  end

  def remove(list, char)
    list.reject { |l| l == char }
  end

  def letters_for_slot(chars, instruction_length, slot)
    chars.each_with_index.filter { |v, i| i % instruction_length == slot }.map(&:first)
  end

  def part2
  end
end

Day4.run if __FILE__ == $PROGRAM_NAME
