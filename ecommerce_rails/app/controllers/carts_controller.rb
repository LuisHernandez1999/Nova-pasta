class CartsController < ApplicationController
  before_action :require_login

  def show
    @cart = current_user.cart
    @cart_items = @cart.cart_items.includes(:product)
  end

  def add
    product = Product.find(params[:product_id])
    quantity = (params[:quantity] || 1).to_i

    if product.stock >= quantity
      current_user.cart.add_product(product, quantity)
      redirect_to cart_path, notice: "#{product.name} adicionado ao carrinho!"
    else
      redirect_to product_path(product), alert: "Estoque insuficiente."
    end
  end

  def remove
    cart_item = current_user.cart.cart_items.find(params[:id])
    cart_item.destroy
    redirect_to cart_path, notice: "Item removido do carrinho."
  end

  def update_quantity
    cart_item = current_user.cart.cart_items.find(params[:id])
    new_quantity = params[:quantity].to_i

    if new_quantity > 0 && cart_item.product.stock >= new_quantity
      cart_item.update(quantity: new_quantity)
      redirect_to cart_path, notice: "Quantidade atualizada."
    else
      redirect_to cart_path, alert: "Quantidade invalida ou estoque insuficiente."
    end
  end
end
