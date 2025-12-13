class ForumPost < ApplicationRecord
  belongs_to :forum_topic, counter_cache: :posts_count
  belongs_to :user
  validates :body, presence: true, length: { maximum: 5000 }
end
