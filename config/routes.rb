Rails.application.routes.draw do
  # devise_for を先に書き、その中でログインURLを上書きします
  devise_for :users
  
  # devise_scope を使うのが Rails の「正解」の書き方です
  devise_scope :user do
    get '/session/new' => 'devise/sessions#new', as: :new_session # 名前が重ならないように
  end

  root to: 'homes#top'
  get 'homes/about' => 'homes#about', as: 'about'
  
  # get 'homes/top' は root と重複するので、なくてもOKです！
end