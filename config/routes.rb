Rails.application.routes.draw do
  resource :session, only: %i[ create destroy ]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :user do
    resources :sleep_events, only: %i[ index create ]
    resources :followings, only: %i[ create destroy ]
    namespace :followings do
      resources :sleep_events, only: %i[ index ]
    end
  end
end
