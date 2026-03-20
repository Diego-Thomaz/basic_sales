# frozen_string_literal: true

require_relative "../models/receipt"
require_relative "product_tax_calculator"
require_relative "money_converter"
require_relative "../models/enriched_product"

class ReceiptBuilder
  def initialize(products)
    @products = products
  end

  def build
    enriched_products = build_enriched_products
    total_sales_taxes = MoneyConverter.convert_to_dollars(enriched_products.sum(&:total_tax))
    total_amount      = MoneyConverter.convert_to_dollars(enriched_products.sum(&:total_price))
    Receipt.new(enriched_products, total_sales_taxes, total_amount)
  end

  private

  attr_reader :products

  def build_enriched_products
    products.map do |product|
      tax = ProductTaxCalculator.new(product).call
      EnrichedProduct.new(product, tax)
    end
  end
end
