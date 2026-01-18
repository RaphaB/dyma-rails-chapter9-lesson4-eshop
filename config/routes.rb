Rails.application.routes.draw do
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  resource :session
  resources :passwords, param: :token
  get "up" => "rails/health#show", as: :rails_health_check

  resources :products, only: %i[index show] do
    scope module: :products do
      resources :reviews, only: %i[new create]
    end
  end

  resources :users, only: %i[new create]

  namespace :users do
    resource :profile, only: %i[show update]
    resource :password, only: %i[update]
  end

  root "home#show"
end
