class RadioStation
  Station = Struct.new(:name, :language, :country, :stream_url, keyword_init: true)

  class << self
    def all
      @all ||= begin
        path = Rails.root.join("config", "radio_stations.yml")
        yaml = YAML.load_file(path)
        (yaml["stations"] || []).map do |h|
          Station.new(
            name: h["name"],
            language: h["language"],
            country: h["country"],
            stream_url: h["stream_url"]
          )
        end
      end
    end

    def by_language(lang)
      return all if lang.blank?
      all.select { |s| s.language == lang }
    end

    def languages
      all.map(&:language).uniq.sort
    end
  end
end
