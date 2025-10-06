Rails.application.routes.draw do
  get "pages/home"
  devise_for :users

  resources :articles do
    resources :comments, only: [:create, :destroy]
    collection do
      get :my_articles
    end
  end

  root "articles#index"
end



