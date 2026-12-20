require_relative "../test/test_helper"
require_relative "day4"

class Day4Test < Minitest::Test
  def my_day(test_input) = Day4.new(input: test_input)

  def test_part_one
    part_one_test_data.each do |td|
      assert_equal td.expected, my_day(td.input).part1, td.message
    end
  end

  def test_part_two
    assert_equal 16, my_day(part_two_test_data).part2
  end

  def part_one_test_data
    [
      TestData.new(input: "rgbrgbrgbr", expected: 3),
      TestData.new(input: "r?r", expected: 1),
      TestData.new(input: "r?g", expected: 3),
      TestData.new(input: "?rv", expected: 2),
      TestData.new(input: <<~TEST_DATA, expected: 16)
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
      TEST_DATA
    ]
  end

  def part_two_test_data
    <<~TEST_DATA
      rro??
      ?g
      ?g???
      ??r?????
      ??g?
      ??
      yy?v?o
      ???v
      b?g??
      ?y??v?or
      ????r?o
      ??
      ?????
      ?r??v?r
    TEST_DATA
  end
end
