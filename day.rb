require "benchmark"

class Day
  attr_reader :raw_input

  def self.run(input: nil) = new(input: input).run

  def initialize(input: nil)
    @raw_input = input || File.read(default_input_path)
  end

  def part1 = raise NotImplementedError, "#part1 not implemented"

  def part2 = raise NotImplementedError, "#part2 not implemented"

  def lines
    @lines ||= raw_input.lines(chomp: true)
  end

  def grid
    @grid ||= lines.map(&:chars)
  end

  def one_big_line
    lines.join.delete("\n")
  end

  def paragraphs
    @paragraphs ||= raw_input.strip.split("\n\n")
  end

  Coordinate = Data.define(:r, :c) do
    def to_s = "#{r}:#{c}"
  end

  def day_name = self.class.name.split("::").last.downcase

  def default_input_path
    input_file_path = File.join(".", day_name, "#{day_name}.dat")
    File.expand_path(input_file_path, __dir__)
  end

  def run_part(label)
    result = nil
    elapsed = Benchmark.realtime { result = yield }
    puts "#{day_name} - #{label}: #{result} (#{(elapsed * 1000).round(2)} ms)"
  end

  def run
    run_part("Part 1") { part1 }
    run_part("Part 2") { part2 }
  rescue NotImplementedError => e
    puts e.message
  end
end
