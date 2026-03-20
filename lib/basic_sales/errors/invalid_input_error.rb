# frozen_string_literal: true

class InvalidInputError < StandardError
  def initialize(msg = "Invalid input format. Expected format: '<quantity> <product_name> at <price>'")
    super
  end
end
