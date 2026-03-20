# frozen_string_literal: true

require "spec_helper"

RSpec.describe ProductCategory do
  subject { described_class.new(name).category }

  describe "#category" do
    context "when the product name contains an exempt keyword such as 'book'" do
      let(:name) { "book" }

      it "returns :exempt" do
        expect(subject).to eq(:exempt)
      end
    end

    context "when the product name does not contain any exempt keywords" do
      let(:name) { "music CD" }

      it "returns :standard" do
        expect(subject).to eq(:standard)
      end
    end
  end
end
