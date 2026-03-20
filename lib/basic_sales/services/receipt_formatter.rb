# frozen_string_literal: true

require_relative "product_tax_calculator"

class ReceiptFormatter
  def initialize(receipt)
    @receipt = receipt
  end

  def call
    receipt_output = products_list_output
    receipt_output << receipt_sales_taxes
    receipt_output << receipt_total_amount
    receipt_output.join("\n")
  end

  private

  attr_reader :receipt

  def products_list_output
    receipt.products.map do |product|
      "#{product_quantity(product)} #{product_name(product)}: #{product_price(product)}"
    end
  end

  def product_quantity(product)
    product.quantity
  end

  def product_name(product)
    "#{product.imported? ? "imported " : ""}#{product.name}"
  end

  def product_price(product)
    format("%.2f", MoneyConverter.convert_to_dollars(product.total_price))
  end

  def receipt_sales_taxes
    "Sales Taxes: #{format("%.2f", receipt.total_sales_taxes)}"
  end

  def receipt_total_amount
    "Total: #{format("%.2f", receipt.total_amount)}"
  end
end
