# frozen_string_literal: true

require "spec_helper"

RSpec.describe MoneyConverter do
  describe ".convert_to_cents" do
    it "converts dollars to cents correctly" do
      expect(MoneyConverter.convert_to_cents(12.49)).to eq(1249)
    end
  end

  describe ".convert_to_dollars" do
    it "converts cents to dollars correctly" do
      expect(MoneyConverter.convert_to_dollars(1249)).to eq(12.49)
    end
  end
end
