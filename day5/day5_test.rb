require_relative "../test/test_helper"
require_relative "day5"

class Day5Test < Minitest::Test
  def my_day(test_input) = Day5.new(input: test_input)

  def test_part_one
    assert_equal 4268, my_day(part_one_test_input).part1
  end

  def test_part_two
    skip "Still figuring this one out"

    assert_equal 35332647, my_day(part_one_test_input).part2
  end

  def test_parse_button
    PARSE_CASES.each do |td|
      day = my_day("")
      day.parse_button(td.input)

      assert_equal 1, day.buttons.length, "#{td.input}: expected exactly one button"
      assert_equal td.expected, day.buttons.first.name, "#{td.input}: wrong button"
    end
  end

  def test_part_two_small_input
    skip "Still figuring this one out"

    assert_equal 1, my_day("[9] [*9]").part2
  end

  PARSE_CASES = [
    TestData.new("[9]", "Num9"),
    TestData.new("[*9]", "OpMult9"),
    TestData.new("[/2]", "OpDiv2"),
    TestData.new("[1->9]", "Replace1With9"),
    TestData.new("[oct]", "Octal"),
    TestData.new("[bksp]", "Backspace")
  ].freeze

  def part_one_test_input
    <<~BUTTONS
      [9] [*9] [/2] [1->9] [oct] [bksp]
    BUTTONS
  end
end
