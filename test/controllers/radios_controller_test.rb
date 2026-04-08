require "test_helper"

class RadiosControllerTest < ActionDispatch::IntegrationTest
  test "index loads" do
    get radios_path
    assert_response :success
    assert_includes @response.body, "电台"
  end

  test "filters by language" do
    get radios_path, params: { lang: "en" }
    assert_response :success
    assert_includes @response.body, "en"
  end
end
