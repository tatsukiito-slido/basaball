Rails.application.routes.draw do
  resources :tweet3s
  root "home#index"   
  resources :tweets
  resources :tweet2s
  resources :tweet3s  
  resources :tweet4s

get 'search_all', to: 'search#all'


end
