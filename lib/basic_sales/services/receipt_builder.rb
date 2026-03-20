# frozen_string_literal: true

require_relative "../models/receipt"
require_relative "product_tax_calculator"
require_relative "money_converter"

class ReceiptBuilder
  def initialize(products)
    @products = products
  end

  def build
    Receipt.new(products_with_calculated_tax, total_sales_taxes, total_amount)
  end

  private

  attr_reader :products

  def products_with_calculated_tax
    @products_with_calculated_tax ||= calculate_product_prices_with_tax
  end

  def total_sales_taxes
    @total_sales_taxes ||= MoneyConverter.convert_to_dollars(products.sum(&method(:product_total_tax)))
  end

  def total_amount
    products_total_price = products_with_calculated_tax.sum(&:price)
    MoneyConverter.convert_to_dollars(products_total_price)
  end

  def calculate_product_prices_with_tax
    products.map do |product|
      products_with_calculated_tax = product.dup
      products_with_calculated_tax.price = product_total_price_with_tax(product)
      products_with_calculated_tax
    end
  end

  def product_total_price(product)
    product.quantity * product.price
  end

  def product_total_tax(product)
    product.quantity * ProductTaxCalculator.new(product).call
  end

  def product_total_price_with_tax(product)
    product_total_price(product) + product_total_tax(product)
  end
end
