class User < ApplicationRecord
  rolify
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :blogs, dependent: :destroy

  has_one_attached :profile

  after_create :assign_default_role, :notify_admin

  def admin?
    has_role?(:admin)
  end

  private

  def assign_default_role
    self.add_role(:user) if self.roles.blank?
  end

  def notify_admin
    UserMailer.new_user_notification(self).deliver_later
  end
end
