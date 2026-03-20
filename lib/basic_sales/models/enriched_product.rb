# frozen_string_literal: true

require "forwardable"

class EnrichedProduct
  extend Forwardable

  attr_reader :product, :unit_tax, :total_price, :total_tax

  def_delegators :product, :name, :quantity, :imported, :imported?, :price

  def initialize(product, unit_tax)
    @product     = product
    @unit_tax    = unit_tax
    @total_tax   = calculate_total_tax
    @total_price = total_price_with_tax
  end

  private

  def calculate_total_tax
    @calculate_total_tax ||= unit_tax * quantity
  end

  def calculate_total_price
    price * quantity
  end

  def total_price_with_tax
    calculate_total_price + calculate_total_tax
  end
end
