Rails.application.routes.draw do

  root "home#index"

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get "signup", to: "users#new"
  post "signup", to: "users#create"

  resources :reservations, only: [:index, :new, :create, :show]

  namespace :admin do
    resources :reservations, only: [:index, :show, :update]
    resources :menus
  end
end
