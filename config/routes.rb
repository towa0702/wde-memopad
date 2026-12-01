
Rails.application.routes.draw do
  get "faces/register"
  get "faces/face"
  put "faces/update"

  get 'help', to: 'help#index'
  resources :categories
  devise_for :users
  get 'memos', to: 'memos#index', as: :user_root
  resources :users
  resources :memos

  # Reveal health status on /up
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root to: 'memos#index'
end
