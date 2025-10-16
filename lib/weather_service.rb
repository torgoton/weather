require "net/http"
require "json"

class WeatherService
  def self.fetch_forecast(latitude, longitude)
    point_data = fetch_point_info(latitude, longitude)
    city = point_data.dig("properties", "relativeLocation", "properties", "city")
    state = point_data.dig("properties", "relativeLocation", "properties", "state")
    forecast_url = point_data.dig("properties", "forecast")

    current = fetch_current_observation(point_data)

    uri = URI(forecast_url)
    response = Net::HTTP.get_response(uri)
    data = JSON.parse(response.body)
    # Rails.logger.info "Weather data: #{data.inspect}"

    # Rails.logger.info "Current observation: #{current.inspect}"

    {
      "city": city,
      "state": state,
      "forecast_url": forecast_url,
      "generated_at": data.dig("properties", "generatedAt"),
      "current": current,
      "periods": data.dig("properties", "periods")
    }
  end

  # Fetches information about a specific geographic point from the weather API
  # This includes the city and state, along with URLs for forecast data
  def self.fetch_point_info(latitude, longitude)
    uri = URI("https://api.weather.gov/points/#{latitude},#{longitude}")
    response = Net::HTTP.get_response(uri)
    JSON.parse(response.body)
  rescue StandardError => e
    Rails.logger.error "Error fetching point info: #{e.message}"
    {}
  end

  def self.fetch_current_observation(point_data)
    observation_url = point_data.dig("properties", "observationStations")
    return {} unless observation_url

    uri = URI(observation_url)
    response = Net::HTTP.get_response(uri)
    stations_data = JSON.parse(response.body)
    first_station_url = stations_data.dig("features", 0, "id")
    return {} unless first_station_url

    station_id = first_station_url.split("/").last
    observation_url = "https://api.weather.gov/stations/#{station_id}/observations/latest"
    uri = URI(observation_url)
    response = Net::HTTP.get_response(uri)
    JSON.parse(response.body)
  rescue StandardError => e
    Rails.logger.error "Error fetching current observation: #{e.message}"
    {}
  end
end
