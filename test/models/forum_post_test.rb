require "test_helper"

class ForumPostTest < ActiveSupport::TestCase
  test "valid post" do
    u = User.create!(email: "fp@example.com", password: "secret", password_confirmation: "secret")
    t = ForumTopic.create!(title: "Hello", user: u)
    p = ForumPost.new(forum_topic: t, user: u, body: "Body")
    assert p.valid?
  end

  test "requires body, topic, user" do
    p = ForumPost.new
    assert_not p.valid?
  end

  test "counter cache increments posts_count" do
    u = User.create!(email: "cc@example.com", password: "secret", password_confirmation: "secret")
    t = ForumTopic.create!(title: "Hello", user: u)
    assert_equal 0, t.posts_count
    ForumPost.create!(forum_topic: t, user: u, body: "Body")
    assert_equal 1, t.reload.posts_count
  end
end
