Rails.application.routes.draw do
  devise_for :users
  # Defines the root path route ("/")
  root "page#index"
  resources :users, only: [ :index ], controller: "users"
end
