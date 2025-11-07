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
end
