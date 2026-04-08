class RadiosController < ApplicationController
  def index
    @languages = RadioStation.languages
    @selected = params[:lang].presence
    @stations = RadioStation.by_language(@selected)
  end
end
