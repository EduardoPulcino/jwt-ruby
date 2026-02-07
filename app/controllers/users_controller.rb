class UsersController < ApplicationController
  def index
    @users = User.all

		render json: { users: @users }
	end

  def create
    @user = User.new(permitted_params)

    if @user.save
      render json: { user: @user }, status: :created
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  private

  def permitted_params
    params.require(:user).permit(:email, :password)
  end
end