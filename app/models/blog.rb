class Blog < ApplicationRecord
  belongs_to :user

  validates :title, presence: true
  validates :content, presence: true
  validates :status, presence: true

  enum :status, [ :draft, :published ]

  paginates_per 5
  max_pages 100

  def self.ransackable_attributes(auth_object = nil)
    [ "title", "content", "status" ]
  end

  after_create :notify_new_blog

  private

  def notify_new_blog
    UserMailer.new_blog_notification(self).deliver_later
  end
end
