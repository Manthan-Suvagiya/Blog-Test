class Admin::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!
  before_action :set_user, only: [ :edit, :update, :destroy ]

  def index
    @users = User.all.includes(:roles)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to admin_users_path, notice: "User was successfully created."
    else
      render :new
    end
  end

  def edit
    @available_roles = Role.pluck(:name)
  end

  def update
    new_role_name = user_params[:role_name]
    if update_user_roles(@user, new_role_name)
      redirect_to admin_users_path, notice: "User role updated successfully."
    else
      render :edit, alert: "Failed to update user role."
    end
  end

  def destroy
    if @user == current_user
      redirect_to admin_users_path, alert: "You cannot delete your own account."
    else
      @user.destroy
      redirect_to admin_users_path, notice: "User deleted successfully."
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:role_name, :email, :password, :password_confirmation)
  end

  def require_admin!
    redirect_to root_path, alert: "Not authorized" unless current_user.has_role?(:admin)
  end
end
