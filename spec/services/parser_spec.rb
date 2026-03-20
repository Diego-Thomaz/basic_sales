# frozen_string_literal: true

require "spec_helper"

RSpec.describe Parser do
  subject { described_class.new(input).parse }

  context "when the input format is valid" do
    let(:input) { ["2 book at 12.49"] }

    it "parses the input correctly", :aggregate_failures do
      expect(subject.first.name).to eq("book")
      expect(subject.first.price).to eq(1249)
      expect(subject.first.quantity).to eq(2)
      expect(subject.first.imported).to eq(false)
    end
  end

  context "when the input format is invalid" do
    let(:input) { ["invalid input"] }

    it "raises an InvalidInputError" do
      expect { subject }.to raise_error(InvalidInputError)
    end
  end
end
