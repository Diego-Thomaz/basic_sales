# frozen_string_literal: true

class Receipt
  attr_reader :products, :total_sales_taxes, :total_amount

  def initialize(products, total_sales_taxes, total_amount)
    @products          = products
    @total_sales_taxes = total_sales_taxes
    @total_amount      = total_amount
  end
end
