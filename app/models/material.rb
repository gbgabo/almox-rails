class Material < ApplicationRecord
  has_many :stock_movements, dependent: :restrict_with_error
  validates :name, presence: true, uniqueness: { case_sensitive: false }

  scope :search_by_name, ->(term) { where("name LIKE ? COLLATE NOCASE", "%#{sanitize_sql_like(term)}%") if term.present? }
  scope :alphabetical, -> { order(:name) }

  def quantity
    ins = stock_movements.inbound.sum(:quantity)
    outs   = stock_movements.outbound.sum(:quantity)
    ins - outs
  end
end
