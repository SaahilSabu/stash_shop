Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resource :session, only: [:create, :destroy]
  resource :user, only: [:create]

  resources :products, only: [:index, :show] do
    collection do
      get :search
    end
  end

  resources :orders, only: [:index, :show, :create]

  resources :carts, only: [:show] do
    member do
      post :add_item
    end
  end

  namespace :admin do
    resources :products, only: [:create, :destroy]
  end
end
