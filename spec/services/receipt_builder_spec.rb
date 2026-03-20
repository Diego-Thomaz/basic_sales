# frozen_string_literal: true

require "spec_helper"
require_relative "../../lib/basic_sales/services/receipt_builder"
require_relative "../../lib/basic_sales/models/receipt"

RSpec.describe ReceiptBuilder do
  subject(:receipt) { described_class.new(products).build }

  describe "#build" do
    let(:products) do
      [
        Product.new("book", 1249, 2, false),
        Product.new("music CD", 1499, 1, false),
        Product.new("imported box of chocolates", 1000, 1, true),
        Product.new("imported bottle of perfume", 4750, 1, true)
      ]
    end

    it "builds a receipt with calculated taxes and total amount", :aggregate_failures do
      expect(receipt.products.size).to eq(4)
      expect(receipt.total_sales_taxes).to eq(9.15)
      expect(receipt.total_amount).to eq(106.62)
    end
  end
end
