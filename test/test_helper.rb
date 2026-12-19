require "minitest/autorun"
require "pry"

TestData = Data.define(:input, :expected, :message) do
  def initialize(input:, expected:, message: "")
    message = "#{input} failed" if message == ""

    super
  end
end
