require "minitest/autorun"
require_relative "day1"

class Day1Test < Minitest::Test
  def test_part_one = assert_equal 186276, day_one.part1

  def test_part_two = assert_equal 193050, day_one.part2

  def day_one = Day1.new(input: test_input)

  def test_input
    <<~TEST_DATA
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
    TEST_DATA
  end
end
