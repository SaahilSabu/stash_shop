class UsersController < ApplicationController
  skip_before_action :authenticate_user!, only: [:create]

  def create
    user = User.new(user_params)

    if user.save
      session[:user_id] = user.id
      render json: { message: "Account created", user: { id: user.id, email: user.email, first_name: user.first_name, last_name: user.last_name } }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :first_name, :last_name)
  end
end
