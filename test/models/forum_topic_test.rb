require "test_helper"

class ForumTopicTest < ActiveSupport::TestCase
  test "valid topic" do
    u = User.create!(email: "ft@example.com", password: "secret", password_confirmation: "secret")
    t = ForumTopic.new(title: "Hello", user: u)
    assert t.valid?
  end

  test "requires title and user" do
    t = ForumTopic.new
    assert_not t.valid?
  end
end
