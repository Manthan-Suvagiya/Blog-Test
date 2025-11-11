class Admin::BlogsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
    @q = Blog.ransack(params[:q])
    @blogs = @q.result.page(params[:page]).per(5)
  end

  def show
    @blog = Blog.find(params[:id])
  end

  def new
    @blog = Blog.new
  end

  def create
    @blog = Blog.new(blog_params)
    if @blog.save
      redirect_to admin_blogs_path, notice: "Blog created successfully."
    else
      render :new
    end
  end

  def edit
    @blog = Blog.find(params[:id])
  end

  def update
    @blog = Blog.find(params[:id])
    if @blog.update(blog_params)
      redirect_to admin_blogs_path, notice: "Blog updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @blog = Blog.find(params[:id])
    @blog.destroy
    redirect_to admin_blogs_path, notice: "Blog deleted successfully."
  end

  private

  def blog_params
    params.require(:blog).permit(:title, :content, :status)
  end

  def require_admin!
    redirect_to root_path, alert: "Not authorized" unless current_user.has_role?(:admin)
  end
end
