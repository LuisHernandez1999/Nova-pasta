class Cart < ApplicationRecord
  belongs_to :user
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  def total
    cart_items.includes(:product).sum { |item| item.product.price * item.quantity }
  end

  def items_count
    cart_items.sum(:quantity)
  end

  def add_product(product, quantity = 1)
    item = cart_items.find_by(product: product)
    if item
      item.update(quantity: item.quantity + quantity)
    else
      cart_items.create(product: product, quantity: quantity)
    end
  end
end
