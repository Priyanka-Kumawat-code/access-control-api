Rails.application.routes.draw do
  # namespace :api do
  #   namespace :v1 do
      post 'register', to: 'users#register'
      post 'login', to: 'users#login'
      get 'profile', to: 'users#profile'

      resources :organizations, only: [:index, :show]
      get 'participate', to: 'participations#participate'
  #   end
  # end
end
