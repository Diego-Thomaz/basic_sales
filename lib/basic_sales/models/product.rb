# frozen_string_literal: true

require_relative "product_category"

class Product
  attr_reader :name, :quantity, :imported, :category
  attr_accessor :price

  def initialize(name, price, quantity, imported)
    @name     = name
    @price    = price
    @quantity = quantity
    @imported = imported
    @category = ProductCategory.new(name).category
  end

  def standard?
    category == ProductCategory::STANDARD_CATEGORY
  end

  def imported?
    imported
  end
end
