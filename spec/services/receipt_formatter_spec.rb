# frozen_string_literal: true

require "spec_helper"
require_relative "../../lib/basic_sales/services/receipt_formatter"
require_relative "../../lib/basic_sales/models/receipt"

RSpec.describe ReceiptFormatter do
  subject { described_class.new(receipt).call }

  describe "#call" do
    let(:receipt) do
      Receipt.new(
        [
          Product.new("book", 2498, 2, false),
          Product.new("music CD", 1649, 1, false),
          Product.new("box of chocolates", 1050, 1, true),
          Product.new("bottle of perfume", 5415, 1, true)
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
