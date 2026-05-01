class SessionsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:create]
  def create
    user = User.find_by(email: params[:email])

    if user.nil?
      render json: { error: "Error loggin in" }, status: :unauthorized
    elsif user.authenticate(params[:password])
      session[:user_id] = user.id
      render json: { message: "Logged in", user: { id: user.id, email: user.email, role: user.role } }
    else
      render json: { error: "Error loggin in" }, status: :unauthorized
    end
  end

  def destroy
    session[:user_id] = nil
    render json: { message: "Logged out" }
  end
end
