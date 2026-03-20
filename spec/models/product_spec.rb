# frozen_string_literal: true

require "spec_helper"

RSpec.describe Product do
  describe "#standard?" do
    it "returns true for standard products" do
      product = Product.new("music CD", 1499, 1, false)
      expect(product.standard?).to be true
    end

    it "returns false for exempt products" do
      product = Product.new("book", 1249, 2, false)
      expect(product.standard?).to be false
    end
  end

  describe "#imported?" do
    it "returns true for imported products" do
      product = Product.new("imported box of chocolates", 1000, 1, true)
      expect(product.imported?).to be true
    end

    it "returns false for non-imported products" do
      product = Product.new("music CD", 1499, 1, false)
      expect(product.imported?).to be false
    end
  end
end
