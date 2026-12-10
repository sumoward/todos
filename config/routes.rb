Rails.application.routes.draw do
  root "todos#index"

  resources :todos, only: %i[index new create] do
    resource :completion, only: %i[create destroy]
  end
  resource :session, only: %i[new create destroy]
  resource :registration, only: %i[new create]

  get "up" => "rails/health#show", as: :rails_health_check
end
