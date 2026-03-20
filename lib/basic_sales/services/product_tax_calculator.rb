# frozen_string_literal: true

require_relative "money_converter"

class ProductTaxCalculator
  BASIC_SALES_TAX_RATE = 0.1
  IMPORT_DUTY_RATE     = 0.05
  BASE_TAX_RATE        = 0.0

  def initialize(product)
    @product = product
  end

  def call
    tax_rate   = calculated_tax_rate
    tax_amount = product.price * tax_rate
    MoneyConverter.convert_to_cents(ceil_to_nearest_005(tax_amount))
  end

  private

  attr_reader :product

  def calculated_tax_rate
    tax  = BASE_TAX_RATE
    tax += BASIC_SALES_TAX_RATE if product.standard?
    tax += IMPORT_DUTY_RATE     if product.imported?
    tax
  end

  def ceil_to_nearest_005(amount)
    (MoneyConverter.convert_to_dollars(amount) * 20).ceil / 20.0
  end
end
