class UserMailer < ApplicationMailer
  default from: "manthansuvagiya25@gmail.com"

  def login_email(user)
    @user = user
    mail(to: @user.email, subject: "You just logged in!")
  end
end
