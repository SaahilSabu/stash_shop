class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  before_action :authenticate_user!

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def user_signed_in? = current_user.present?

  def authenticate_user!
    render json: { error: "Unauthorized" }, status: :unauthorized if !user_signed_in?
  end

  def require_admin!
    render json: { error: "Forbidden" }, status: :forbidden if !current_user&.admin?
  end
end
