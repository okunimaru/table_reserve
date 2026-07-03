class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :require_login

  helper_method :current_user

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    unless current_user
      redirect_to root_path, alert: "ログインしてください"
    end
  end

  def require_admin
    unless current_user&.role == "admin"
      redirect_to root_path, alert: "管理者権限が必要です"
    end
  end
end
