class StockMovement < ApplicationRecord
  belongs_to :material
  belongs_to :user

  enum :movement_type, { inbound: "inbound", outbound: "outbound" }

  validates :movement_type, presence: true
  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
end
