require "minitest/autorun"
require_relative "day1"

class Day1Test < Minitest::Test

  def test_the_tests
    day_one = Day1.new(input: test_input)
    refute_empty day_one.part1
  end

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
