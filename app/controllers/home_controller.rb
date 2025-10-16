class HomeController < ApplicationController
  before_action :set_zip_code, only: [ :index ]

  def set_zip_code
    return if params[:location].blank?

    zip = params[:location]
    if zip =~ /^\d{5}$/
      @zip_code = ZipCode.find_by(zip_code: zip)
      if @zip_code.nil?
        flash.now[:error] = "ZIP code #{zip} not found in database."
      end
    else
      @zip_code = nil
      flash.now[:error] = "Location must be a valid 5-digit ZIP code."
    end
  end

  def index
    return unless @zip_code

    @forecast_cached = @zip_code.recent_forecast?
    @weather_data = @zip_code.weather_data
  end

  def find
    zip = params[:location]
    if zip.blank? || zip !~ /^\d{5}$/
      flash.now[:error] = "Location must be a valid 5-digit ZIP code."
      render :index and return
    end

    @zip_code = ZipCode.find_by(zip_code: zip)
    if @zip_code.nil?
      flash.now[:error] = "ZIP code #{zip} not found in database."
      render :index and return
    end
    redirect_to home_index_path(location: zip)
  end
end
