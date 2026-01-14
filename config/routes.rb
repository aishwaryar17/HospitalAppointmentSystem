Rails.application.routes.draw do
  # resources :patients
  # get "/welcome", to: "welcome#index"
  # get "/doctors", to: "doctor#display"
  # get '/doctor/:id', to: 'doctor#show'
  # get "welcome/index"
  get '/doctors/new', to: 'doctors#new'

  root "welcome#index" #hash is used for only defining the root path
  resources :appointments
  resources :doctors
  resources :patients







  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
end