require "minitest/autorun"
require_relative "day2"

class Day2Test < Minitest::Test
  def test_part_one
    assert_equal [16, 11, 30, 35], day_two(input_one).part1
  end

  def test_part_two
    assert_equal [32, 33, 55, 103], day_two(input_two).part2
  end

  def test_sort_for_distance
    # Tell me you're a Go developer without saying "I'm a Go developer"
    test_data = [
      {input: "rybryb", expected: "rrbbyy"},
      {input: "vrvbvg", expected: "rvvvbg"}
    ]

    test_data.each do |td|
      assert_equal td[:expected], day_two("foo").sort_for_distance(td[:input])
    end
  end

  def day_two(test_input) = Day2.new(input: test_input)

  def input_one
    <<~TEST_DATA
      obbvb
      roygbv
      vbgyor
      vvvvvv
    TEST_DATA
  end

  def input_two
    <<~TEST_DATA
      rybryb
      vrvbvg
      groovyyoyo
      roygbvroygbvroygbv
    TEST_DATA
  end
end
