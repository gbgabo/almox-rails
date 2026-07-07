class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :validatable

  has_many :stock_movements, dependent: :restrict_with_error

  before_destroy :block_destroy

  private

  def block_destroy
    errors.add(:base, "usuários não podem ser excluídos")
    throw :abort
  end
end
