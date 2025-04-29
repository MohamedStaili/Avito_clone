require "sidekiq/web"
Rails.application.routes.draw do
  get "/annonce/search", to: "annonce#search", as: "search_annonces"
  get "/annonce/category/", to: "annonce#categorySearch", as: "category_search"
  get "/", to: "annonce#index"
  get "/annonce/new", to: "annonce#new"
  post "/annonces", to: "annonce#create"
  # get "/annonce/:id", to: "annonce#edit"
  get "/annonces/:id", to: "annonce#show"
  get "/annonces/:id/edit", to: "annonce#edit"
  patch "/annonces/:id", to: "annonce#update"
  delete "/annonces/:id", to: "annonce#destroy"
  resources :annonces
  delete "/sessions", to: "sessions#destroy", as: "logout"
  resources :sessions, only: [ :create, :new ]
  resources :users
  root "annonce#index"
  resources :messages, only: [ :create, :new, :delete ]
  resources :annonces do
    resources :commentaires, only: [ :create, :destroy ]
  end
  resources :passwords, only: %i[new create update ]
  mount ActionCable.server => "/cable"
  mount Sidekiq::Web => "/sidekiq"
  resources :notifications, only: [ :index, :update ]
  post "notifications/mark_all_as_viewed", to: "notifications#mark_all_as_viewed"
end
