Rails.application.routes.draw do
  root to: "todos#index"

  resources :todos, only: [:index, :new, :create] do
    resource :completion, only: [:create, :destroy]
  end
  resources :sessions, only: [:new, :create]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
