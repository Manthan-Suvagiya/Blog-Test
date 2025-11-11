class User::BlogsController < ApplicationController
  before_action :authenticate_user!

  # All blogs (default index)
  def index
    @q = Blog.ransack(params[:q])
    @blogs = @q.result.page(params[:page]).per(5)
  end

  # Only current user blogs
  def my_blogs
    @q = current_user.blogs.ransack(params[:q])
    @blogs = @q.result.page(params[:page]).per(5)
    render :index   # reuse the same index view
  end

  def show
    @blog = Blog.find(params[:id])
  end

  def new
    @blog = current_user.blogs.new
  end

  def create
    @blog = current_user.blogs.new(blog_params)
    if @blog.save
      redirect_to user_my_blogs_path, notice: "Blog created successfully."
    else
      render :new
    end
  end

  def edit
    @blog = current_user.blogs.find(params[:id])
  end

  def update
    @blog = current_user.blogs.find(params[:id])
    if @blog.update(blog_params)
      redirect_to user_my_blogs_path, notice: "Blog updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @blog = current_user.blogs.find(params[:id])
    @blog.destroy
    redirect_to user_my_blogs_path, notice: "Blog deleted successfully."
  end

  private

  def blog_params
    params.require(:blog).permit(:title, :content, :status)
  end
end
