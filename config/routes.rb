Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :tasks do
    member do
      patch :toggle
    end
    collection do
      get :completed
    end
  end

  root "tasks#index"
end
