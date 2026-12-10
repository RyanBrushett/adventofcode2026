require_relative "../day"

class Day1 < Day
  def part1
    top_three = tallied_items.first(3).map(&:first)
    product_of(top_three)
  end

  def part2
    bottom_three = tallied_items.last(3).map(&:first)
    product_of(bottom_three)
  end

  private

  def tallied_items = lines.tally.sort_by { |_k, v| -v }

  def product_of(items) = items.map(&:to_i).inject(1, :*)
end

Day1.run if __FILE__ == $PROGRAM_NAME
