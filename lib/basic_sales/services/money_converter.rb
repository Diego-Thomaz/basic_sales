# frozen_string_literal: true

require "bigdecimal"
require "bigdecimal/util"

# This class provides utility methods to convert between dollars and cents.
# It uses BigDecimal to ensure precision in financial calculations, avoiding issues with floating-point arithmetic.
class MoneyConverter
  def self.convert_to_cents(amount)
    (amount.to_d * 100).to_i
  end

  def self.convert_to_dollars(cents)
    (cents.to_d / 100)
  end
end
