require_relative "../day"

class Day5 < Day
  attr_accessor :buttons

  def initialize(input: nil)
    @buttons = []
    super
  end

  def part1
    numbers_we_can_make = Set.new.add(0)
    lines.each do |line|
      line.split(" ").each { |btn| parse_button(btn) }
      permutations = buttons.repeated_permutation(3).to_a
      permutations.each do |button_set|
        display = 0
        button_set.each do |button|
          display = button.press(display)
        end
        numbers_we_can_make.add(display)
      end
    end

    numbers_we_can_make.map(&:to_i).sum
  end

  def part2
    numbers_we_can_make = Set.new.add(0)
    lines.each do |line|
      line.split(" ").each { |btn| parse_button(btn) }
    end
    numbers_we_can_make.map(&:to_i).sum
  end

  Button = Struct.new(:name, :action) do
    def press(display) = action.call(display)
  end

  def parse_button(button)
    op_match = %r{^([*/])(\d)$}
    digit_match = /^(\d{1})$/
    replace_match = %r{^(\d)->(\d)$}
    case button[1...-1]
    when "bksp"
      buttons << Button.new("Backspace", ->(display) { (display.to_s.length == 1) ? "0" : display.to_s[...-1] })
    when "oct"
      buttons << Button.new("Octal", ->(display) { display.to_i.to_s(8) })
    when digit_match
      num = Regexp.last_match(1)
      buttons << Button.new("Num#{num}", ->(display) { (display.to_s == "0") ? num : "#{display}#{num}" })
    when op_match
      op = Regexp.last_match(1)
      op_name = (op == "*") ? "Mult" : "Div"
      num = Regexp.last_match(2).to_i
      buttons << Button.new("Op#{op_name}#{num}", ->(display) { display.to_i.send(op, num).to_s })
    when replace_match
      before = Regexp.last_match(1)
      after = Regexp.last_match(2)
      buttons << Button.new("Replace#{before}With#{after}", ->(display) { display.to_s.gsub(before, after) })
    end
  end
end

Day5.run if __FILE__ == $PROGRAM_NAME
