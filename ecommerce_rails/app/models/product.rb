class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy

  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :slug, presence: true, uniqueness: true

  before_validation :generate_slug, on: :create

  scope :available, -> { where("stock > 0") }
  scope :by_category, ->(category_id) { where(category_id: category_id) if category_id.present? }

  def available?
    stock > 0
  end

  private

  def generate_slug
    self.slug = name&.parameterize
  end
end
