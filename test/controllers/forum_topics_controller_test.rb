require "test_helper"

class ForumTopicsControllerTest < ActionDispatch::IntegrationTest
  test "index loads" do
    get forum_topics_path
    assert_response :success
  end

  test "create requires login" do
    post forum_topics_path, params: { forum_topic: { title: "T" } }
    assert_response :redirect
  end
end
