Rails.application.routes.draw do
  resources :projects do
  resources :tasks, only: [:create, :update, :destroy]
  end

  devise_for :users

  authenticated :user do
    root to: "projects#index", as: :authenticated_root
  end

  unauthenticated do
    root to: redirect("/users/sign_in")
  end

  get "up" => "rails/health#show", as: :rails_health_check
end

