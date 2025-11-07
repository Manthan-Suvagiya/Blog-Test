class BlogsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_blog, only: %i[ show edit update destroy ]

  def index
    # @blogs = Blog.all
    @q = Blog.ransack(params[:q])
    @blogs = @q.result.page(params[:page]).per(5)
  end

  def show
  end

  def new
    @blog = current_user.blogs.new
  end

  def edit
    @user = User.find(params[:id])
    @roles = Role.all.pluck(:name)
  end

  def create
    @blog = current_user.blogs.new(blog_params)
    authorize @blog
    if @blog.save
      redirect_to @blog, notice: "Blog created successfully."
    else
      render :new
    end
  end

  def update
    authorize @blog
    if @blog.update(blog_params)
      redirect_to @blog, notice: "Blog updated successfully."
    else
      render :edit
    end
  end

  def destroy
    authorize @blog
    @blog.destroy
    redirect_to blogs_path, notice: "Blog deleted successfully."
  end

  private
    def set_blog
      @blog = Blog.find(params[:id])
    end

    def blog_params
      params.require(:blog).permit(:title, :content, :status)
    end
end
