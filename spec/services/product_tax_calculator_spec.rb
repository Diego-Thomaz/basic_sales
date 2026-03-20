# frozen_string_literal: true

require "spec_helper"

RSpec.describe ProductTaxCalculator do
  subject { described_class.new(product).call }

  describe "#call" do
    context "when the product is exempt and not imported" do
      let(:product) { Product.new("book", 1249, 2, false) }

      it "calculates the tax correctly" do
        expect(subject).to eq(0)
      end
    end

    context "when the product is standard and not imported" do
      let(:product) { Product.new("music CD", 1499, 1, false) }

      it "calculates the tax correctly" do
        expect(subject).to eq(1.50)
      end
    end

    context "when the product is exempt and imported" do
      let(:product) { Product.new("imported box of chocolates", 1000, 1, true) }

      it "calculates the tax correctly" do
        expect(subject).to eq(0.50)
      end
    end

    context "when the product is standard and imported" do
      let(:product) { Product.new("imported bottle of perfume", 4750, 1, true) }

      it "calculates the tax correctly" do
        expect(subject).to eq(7.15)
      end
    end
  end
end
