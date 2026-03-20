# frozen_string_literal: true

require "spec_helper"
require_relative "../../lib/basic_sales/services/receipt_formatter"
require_relative "../../lib/basic_sales/models/receipt"

RSpec.describe ReceiptFormatter do
  subject { described_class.new(receipt).call }

  describe "#call" do
    let(:products) do
      [
        Product.new("book", 1249, 2, false),
        Product.new("music CD", 1499, 1, false),
        Product.new("box of chocolates", 1000, 1, true),
        Product.new("bottle of perfume", 4750, 1, true)
      ]
    end

    let(:receipt) do
      Receipt.new(
        [
          EnrichedProduct.new(products[0], 0),
          EnrichedProduct.new(products[1], 150),
          EnrichedProduct.new(products[2], 50),
          EnrichedProduct.new(products[3], 665)
        ],
        9.15,
        106.62
      )
    end

    let(:expected_output) do
      "2 book: 24.98\n" \
      "1 music CD: 16.49\n" \
      "1 imported box of chocolates: 10.50\n" \
      "1 imported bottle of perfume: 54.15\n" \
      "Sales Taxes: 9.15\n" \
      "Total: 106.62"
    end

    it "formats the receipt correctly" do
      expect(subject).to eq(expected_output)
    end
  end
end
