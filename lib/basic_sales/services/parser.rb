# frozen_string_literal: true

require_relative "../models/product"
require_relative "../errors/invalid_input_error"
require_relative "money_converter"

class Parser
  # This regex matches the input format: "2 book at 12.49"
  # it validates that the input starts with a quantity (one or more digits), followed by a product name
  # (any characters), and ends with a price (a number with two decimal places).
  INPUT_REGEX = /^(\d+)\s(.+)\sat\s(\d+\.\d{2})$/.freeze

  def initialize(inputs)
    @inputs = inputs
  end

  def parse
    inputs.map do |input|
      match = INPUT_REGEX.match(input)
      raise InvalidInputError unless match

      quantity = match[1].to_i
      name     = parse_name(match[2])
      imported = imported?(match[2])
      price    = MoneyConverter.convert_to_cents(match[3])

      Product.new(name, price, quantity, imported)
    end.compact
  end

  private

  attr_reader :inputs

  def parse_name(name)
    name.gsub("imported", "").strip
  end

  def imported?(name)
    name.include?("imported")
  end
end
