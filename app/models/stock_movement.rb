class StockMovement < ApplicationRecord
  belongs_to :material
  belongs_to :user

  enum :movement_type, { inbound: "inbound", outbound: "outbound" }

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validate :enough_quantity, if: :outbound?
  validate :during_business_hours, if: :outbound?

  private

  def enough_quantity
    return if material.nil? || quantity.blank?

    current_quantity = material.quantity
    if quantity > current_quantity
      errors.add(:quantity, "insuficiente em estoque (saldo atual: #{current_quantity})")
    end
  end

  def during_business_hours
    now = Time.current
    business_day = (1..5).cover?(now.wday) # 1 = segunda ... 5 = sexta
    allowed_time = now.hour >= 9 && now.hour < 18

    unless business_day && allowed_time
      errors.add(:base, "retiradas só são permitidas de segunda a sexta, das 9h às 18h")
    end
  end
end
