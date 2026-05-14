class ApplicationController < ActionController::Base
  #before_action :authenticate_user!, except: [:top, :about]
  # Deviseのヘルパーメソッドをビューでも使うための設定
  helper_method :user_signed_in?, :current_user, :user_signed_out?
  #allow_browser versions: :modern
end