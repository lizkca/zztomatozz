require "test_helper"

class RadioStationTest < ActiveSupport::TestCase
  test "loads all stations from yaml" do
    stations = RadioStation.all
    assert stations.any?, "should load stations"
    assert stations.all? { |s| s.name.present? && s.stream_url.present? && s.language.present? }
  end

  test "languages list is unique and sorted" do
    langs = RadioStation.languages
    assert_equal langs.uniq.sort, langs
  end

  test "filter by language" do
    en = RadioStation.by_language("en")
    assert en.all? { |s| s.language == "en" }
  end
end
