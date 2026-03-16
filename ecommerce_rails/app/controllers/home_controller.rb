class HomeController < ApplicationController
  def index
    @featured_products = Product.available.order(created_at: :desc).limit(8)
    @categories = Category.all
  end
end
