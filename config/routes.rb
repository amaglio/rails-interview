Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
       resources :todo_lists, only: %i[index create show destroy update], path: :todolists
    end
  end

  resources :todo_lists, only: %i[index new], path: :todolists
end
