class ForumTopic < ApplicationRecord
  belongs_to :user
  has_many :forum_posts, dependent: :destroy
  validates :title, presence: true, length: { maximum: 200 }
end
