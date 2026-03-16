Rails.application.routes.draw do
  root "home#index"

  # Auth
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  get "signup", to: "registrations#new"
  post "signup", to: "registrations#create"

  # Products & Categories
  resources :products
  resources :categories

  # Cart
  get "cart", to: "carts#show"
  post "cart/add", to: "carts#add", as: :add_to_cart
  delete "cart/remove/:id", to: "carts#remove", as: :remove_cart_item
  patch "cart/update/:id", to: "carts#update_quantity", as: :update_cart_item

  # Orders
  resources :orders, only: [ :index, :show, :new, :create ]

  get "up" => "rails/health#show", as: :rails_health_check
end
