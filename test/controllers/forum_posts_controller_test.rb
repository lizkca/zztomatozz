require "test_helper"

class ForumPostsControllerTest < ActionDispatch::IntegrationTest
  test "create requires login" do
    u = User.create!(email: "a@example.com", password: "secret", password_confirmation: "secret")
    t = ForumTopic.create!(title: "Hello", user: u)
    post forum_topic_forum_posts_path(t), params: { forum_post: { body: "B" } }
    assert_response :redirect
  end
end
