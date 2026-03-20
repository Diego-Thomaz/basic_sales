# frozen_string_literal: true

require "pry"
require_relative "basic_sales/version"
require_relative "basic_sales/services/parser"
require_relative "basic_sales/services/product_tax_calculator"
require_relative "basic_sales/services/receipt_builder"
require_relative "basic_sales/services/receipt_formatter"

module BasicSales
  class Error < StandardError; end
end
