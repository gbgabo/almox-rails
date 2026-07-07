class Material < ApplicationRecord
  validates :name, presence: true, uniqueness: { case_sensitive: false }

  scope :search_by_name, ->(term) { where("name LIKE ? COLLATE NOCASE", "%#{sanitize_sql_like(term)}%") if term.present? }
  scope :alphabetical, -> { order(:name) }
end
