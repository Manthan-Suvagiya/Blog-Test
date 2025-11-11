class UserMailer < ApplicationMailer
  default from: "manthansuvagiya25@gmail.com"

  def new_user_notification(user)
    @user = user
    puts @user.inspect
    mail(to: @user.email, subject: "New User Signed Up!")
  end

  def new_blog_notification(blog)
    @blog = blog
    @user = blog.user
    @admin_email = User.with_role(:admin).pluck(:email)
    mail(to: @admin_email, subject: "New Blog Created by #{@user.email}")
  end
end
