require "minitest/autorun"
require_relative "day3"

class Day3Test < Minitest::Test
  def my_day(test_input) = Day3.new(input: test_input)

  def test_part_one
    part_one_test_data.each do |td|
      assert_equal td[:expected], my_day(td[:input]).part1
    end
  end

  def test_part_two
  end

  def part_one_test_data
    [
      {
        input: <<~DATA,
          #...#
          .....
          .....
          .....
          #...#
        DATA
        expected: 1
      },
      {
        input: <<~DATA,
          .#..#
          .....
          .....
          .#..#
          .....
        DATA
        expected: 1
      },
      {
        input: <<~DATA,
          .....
          .....
          .##..
          .##..
          .....
        DATA
        expected: 1
      },
      {
        input: <<~DATA,
          #.###
          .##.#
          ##.##
          .#.#.
          .##.#
        DATA
        expected: 1
      },
      {
        input: <<~DATA,
          #..#
          .##.
          .##.
          #..#
        DATA
        expected: 2
      },
      {
        input: <<~DATA,
          #...#
          .....
          ..#.#
          .....
          #.#.#
        DATA
        expected: 2
      },
      {
        input: <<~DATA,
          #...#..
          .......
          ..#...#
          .......
          #...#..
          .......
          ..#...#
        DATA
        expected: 2
      },
      {
        input: <<~DATA,
          .##..
          .##.#
          .....
          #.##.
          ..##.
        DATA
        expected: 2
      },
      {
        input: <<~DATA,
          #.#.#
          .....
          #.#.#
          .....
          #.#.#
        DATA
        expected: 5
      },
      {
        input: <<~DATA,
          #####
          #####
          #####
          #####
          #####
        DATA
        expected: 30
      }
    ]
  end
end
