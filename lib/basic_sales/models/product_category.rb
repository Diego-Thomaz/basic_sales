# frozen_string_literal: true

class ProductCategory
  EXEMPT_PRODUCTS   = %w[book chocolate pills].freeze
  STANDARD_CATEGORY = :standard
  EXEMPT_CATEGORY   = :exempt

  def initialize(name)
    @name = name
  end

  def category
    exempt? ? EXEMPT_CATEGORY : STANDARD_CATEGORY
  end

  private

  attr_reader :name

  def exempt?
    EXEMPT_PRODUCTS.any? { |product| normalize_name.include?(product) }
  end

  def normalize_name
    name.downcase
  end
end
