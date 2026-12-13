require_relative "../day"

class Day3 < Day
  TARGET_CHAR = "#"

  def part1
    max_length = lines.first.length - 1
    char_coord_set.sum do |coord|
      (1..max_length).count do |side_length|
        forms_a_square?(coord, side_length)
      end
    end
  end

  def part2
  end

  def char_coord_set
    @char_coords ||= begin
      grid.each_with_index.flat_map do |row, r|
        row.each_with_index.filter_map do |cell, c|
          Coordinate.new(r, c) if cell == TARGET_CHAR
        end
      end
    end.to_set
  end

  def forms_a_square?(coord, side_length)
    row_corner = Coordinate.new(coord.r, coord.c + side_length)
    col_corner = Coordinate.new(coord.r + side_length, coord.c)
    far_corner = Coordinate.new(coord.r + side_length, coord.c + side_length)

    [row_corner, col_corner, far_corner].all? { |c| char_coord_set.include?(c) }
  end
end

Day3.run if __FILE__ == $PROGRAM_NAME
