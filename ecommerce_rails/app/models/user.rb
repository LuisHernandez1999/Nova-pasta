class User < ApplicationRecord
  has_secure_password

  has_one :cart, dependent: :destroy
  has_many :orders, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }

  enum :role, { customer: 0, admin: 1 }

  after_create :create_cart

  private

  def create_cart
    Cart.create(user: self)
  end
end
