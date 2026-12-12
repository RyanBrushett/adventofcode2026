require "minitest/autorun"
require_relative "day2"

class Day2Test < Minitest::Test
  def test_part_one
    assert_equal [16, 11, 30, 35], day_two(test_input_part_one).part1
  end

  def day_two(test_input) = Day2.new(input: test_input)

  def test_input_part_one
    <<~TEST_DATA
      obbvb
      roygbv
      vbgyor
      vvvvvv
    TEST_DATA
  end
end
