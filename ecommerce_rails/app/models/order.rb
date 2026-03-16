class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  enum :status, { pending: 0, confirmed: 1, shipped: 2, delivered: 3, cancelled: 4 }

  validates :address, presence: true
  validates :total, presence: true, numericality: { greater_than: 0 }

  def self.create_from_cart(cart, address)
    return nil if cart.cart_items.empty?

    order = cart.user.orders.build(
      total: cart.total,
      status: :pending,
      address: address
    )

    cart.cart_items.includes(:product).each do |item|
      order.order_items.build(
        product: item.product,
        quantity: item.quantity,
        unit_price: item.product.price
      )
    end

    if order.save
      cart.cart_items.each do |item|
        item.product.decrement!(:stock, item.quantity)
      end
      cart.cart_items.destroy_all
    end

    order
  end
end
