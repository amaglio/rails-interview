# frozen_string_literal: true

require 'sidekiq/web'

Rails.application.routes.draw do
  root 'todo_lists#index'
  mount Rswag::Api::Engine => '/api-docs'
  mount Rswag::Ui::Engine => '/api-docs'
  mount Sidekiq::Web => '/sidekiq'

  # API
  namespace :api do
    namespace :v1 do
      resources :todo_lists, only: %i[index create show destroy update], path: :todolists do
        resources :todo_items, only: %i[index create show destroy update], path: :todoitems
        resources :todo_items_batches, only: [:create]
      end
    end
  end

  # WEB
  resources :todo_lists, only: %i[index new show create update destroy], path: :todolists do
    resources :todo_items, only: %i[new index edit create show destroy update], path: :todoitems
    resources :todo_items_batches, only: %i[create]
  end

  mount ActionCable.server => '/cable'

  get 'health' => 'health#show'
end
