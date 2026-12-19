require "minitest/autorun"
require_relative "day4"

class Day4Test < Minitest::Test
  def my_day(test_input) = Day4.new(input: test_input)

  def test_part_one
    assert_equal 3, my_day(part_one_test_data).part1
  end

  def test_part_two
  end

  def part_one_test_data
    <<~DATA
      rgbrgbrgbr
    DATA
  end
end
