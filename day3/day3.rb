require_relative "../day"

class Day3 < Day
  TARGET_CHAR = "#"

  def part1
    char_coords = Set[]
    grid.each_with_index do |row, r|
      row.each_with_index do |cell, c|
        char_coords << Coordinate.new(r, c) if cell == TARGET_CHAR
      end
    end

    square_count = 0
    char_coords.each do |coord|
      (1..lines.first.length).each do |side_length|
        if char_coords.include?(Coordinate.new(coord.r, coord.c + side_length))
          if char_coords.include?(Coordinate.new(coord.r + side_length, coord.c)) && char_coords.include?(Coordinate.new(coord.r + side_length, coord.c + side_length))
            square_count += 1
          end
        end
      end
    end

    square_count
  end

  def part2
  end
end

Day3.run if __FILE__ == $PROGRAM_NAME
