class OrdersController < ApplicationController
  before_action :require_login

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
    @order = current_user.orders.find(params[:id])
    @order_items = @order.order_items.includes(:product)
  end

  def new
    @cart = current_user.cart
    if @cart.cart_items.empty?
      redirect_to cart_path, alert: "Seu carrinho esta vazio."
    end
  end

  def create
    @order = Order.create_from_cart(current_user.cart, params[:address])
    if @order&.persisted?
      redirect_to @order, notice: "Pedido realizado com sucesso!"
    else
      flash.now[:alert] = "Erro ao criar pedido."
      render :new, status: :unprocessable_entity
    end
  end
end
