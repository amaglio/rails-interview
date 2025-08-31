Rails.application.routes.draw do
  mount Rswag::Api::Engine => '/api-docs'
  mount Rswag::Ui::Engine => '/api-docs'
  namespace :api do
    namespace :v1 do
       resources :todo_lists, only: %i[index create show destroy update], path: :todolists do
        resources :todo_items, only: %i[index create show destroy update], path: :todoitems
       end
    end
  end

  resources :todo_lists, only: %i[index new], path: :todolists
end
