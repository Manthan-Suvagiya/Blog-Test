class UsersController < ApplicationController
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
        UserMailer.login_email(@user).deliver_now
        redirect_to root_path, notice: "User was successfully created and welcome email sent."
    else
        render :new
    end
  end

  def edit
    @user = User.find(params[:id])
    @available_roles = Role.pluck(:name)
  end

  def update
    @user = User.find(params[:id])
    new_role_name = user_params[:role_name]

    if update_user_roles(@user, new_role_name)
      redirect_to users_path, notice: "User role was successfully updated."
    else
      @available_roles = Role.pluck(:name)
      render :edit, alert: "Failed to update user role."
    end
  end

  def destroy
    if @user == current_user
      redirect_to users_path, alert: "You cannot delete your own account."
      return
    end

    @user.destroy
    redirect_to users_path, notice: "User was successfully deleted."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:role_name, :email, :password, :password_confirmation)
  end

  def require_admin!
    unless current_user.has_role?(:admin)
      redirect_to root_path, alert: "You are not authorized to perform that action."
    end
  end
end
