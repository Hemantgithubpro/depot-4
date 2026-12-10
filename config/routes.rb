Rails.application.routes.draw do
  get "ratings/create"
  get "ratings/index"
  get "ratings/show"
  constraints(->(request) { FirefoxConstraint.new.allowed_browser?(request) }) do
    get "admin" => "admin#index"

    namespace :admin do
      resources :reports
      resources :categories, only: :index
      get "categories/:id/books", to: "categories#books", constraints: { id: /[0-9]+/ }, as: :category_books
      get "categories/:id/books", to: redirect("/")
    end

    get "up" => "rails/health#show", as: :rails_health_check

    resources :support_requests, only: %i[ index update ]

    get "users/orders", to: "users#orders", as: :user_orders
    get "users/line_items", to: "users#line_items", as: :user_line_items
    get "/my-orders", to: "users#orders"
    get "/my-items", to: "users#line_items"
    resources :users
    resources :products, path: "books"
    resource :session
    resources :passwords, param: :token
    resources :categories, only: %i[ index ]

    scope "(:locale)" do
      resources :orders
      resources :line_items
      resources :carts
      root "store#index", as: "store_index", via: :all
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
