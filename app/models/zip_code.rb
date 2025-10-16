class ZipCode < ApplicationRecord
  WEATHER_CACHE_DURATION = 30.minutes

  validates_presence_of :zip_code
  validates_format_of :zip_code, with: /\A\d{5}\z/

  validates_presence_of :city, :state, :latitude, :longitude
  validates_numericality_of :latitude, :longitude

  def weather_data
    return forecast_data if recent_forecast?

    data = WeatherService.fetch_forecast(latitude, longitude)
    if data.present?
      self.forecast_data = data
      self.last_fetched_at = Time.current
      save
    end
    forecast_data
  end

  def recent_forecast?
    return true if forecast_data.present? && last_fetched_at && last_fetched_at > WEATHER_CACHE_DURATION.ago
    false
  end
end
