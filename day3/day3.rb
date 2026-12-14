require_relative "../day"

class Day3 < Day
  TARGET_CHAR = "#"
  def part1 = count_squares { |tilt| tilt.zero? }

  def part2 = count_squares { |tilt| tilt.zero? || tilt.positive? }

  def count_squares
    char_coord_set.sum do |coord|
      char_coord_set.count do |other|
        tilt = other.r - coord.r
        next unless yield(tilt)
        forms_a_square?(coord, other, tilt)
      end
    end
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

  def forms_a_square?(coord, other, tilt)
    side_length = other.c - coord.c
    return false unless side_length > 0

    left_corner = Coordinate.new(coord.r + side_length, coord.c - tilt)
    bottom_corner = Coordinate.new(coord.r + tilt + side_length, coord.c - tilt + side_length)
    [left_corner, bottom_corner].all? { |c| char_coord_set.include?(c) }
  end
end

Day3.run if __FILE__ == $PROGRAM_NAME
