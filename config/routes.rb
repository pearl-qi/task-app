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

  namespace :api do
    namespace :v1 do
      resources :tasks, only: [ :index, :show, :create ]
    end
  end
  root "tasks#index"
end
