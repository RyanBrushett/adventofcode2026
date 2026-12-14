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
    part_two_test_data.each do |td|
      assert_equal td[:expected], my_day(td[:input]).part2, td[:message]
    end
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

  def part_two_test_data
    [
      {
        input: <<~DATA,
          #...#
          .....
          .....
          .....
          #...#
        DATA
        expected: 1,
        message: "Proper square"
      },
      {
        input: <<~DATA,
          .#...
          ....#
          .....
          #....
          ...#.
        DATA
        expected: 1,
        message: "Rotation of one row"
      },
      {
        input: <<~DATA,
          ..#..
          .....
          #...#
          .....
          ..#..
        DATA
        expected: 1,
        message: "Rotation of two rows"
      },
      {
        input: <<~DATA,
          ....#..
          .......
          #......
          .......
          ......#
          .......
          ..#....
        DATA
        expected: 1,
        message: "Rotation of four rows"
      },
      {
        input: <<~DATA,
          #..#..#
          .......
          .......
          #..#..#
          .......
          .......
          #..#..#
        DATA
        expected: 6,
        message: "Four smalls, a medium and a large"
      },
      {
        input: <<~DATA,
          ..#....
          ....#..
          .#....#
          ...#...
          #....#.
          ..#....
          ....#..
        DATA
        expected: 6,
        message: "A bunch of rotated lil squares"
      },
      {
        input: <<~DATA,
          #.###
          .##.#
          ##.##
          .#.#.
          .##.#
        DATA
        expected: 5,
        message: "Looks like a mess"
      },
      {
        input: <<~DATA,
          #######
          #######
          #######
          #######
          #######
          #######
          #######
        DATA
        expected: 196,
        message: "Map's full of #"
      }
    ]
  end
end
