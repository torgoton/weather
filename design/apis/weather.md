# Weather

This app provides weather forecasts for a requested ZIP code.

The API we're using is provided by https://www.weather.gov/documentation/services-web-api

To get a forecast, we have to supply an office and grid point, which was not investigated,
or a latitude and longitude and request the office and grid point.

We're using the latter, provided by the ZIP code database and loaded into the ZipCodes table.

To get a forecast for a given ZIP code:
1. Look up the ZIP code in the ZipCodes table to get latitude and longitude
2. Call https://api.weather.gov/points/{latitude},{longitude} to get the forecast link
3. Call the forecast URL provided in the response to get the forecast data

Step 2 returns a JSON object that contains 3 forecast URLs.

NOTE that while we could cache or even pre-compute these forecast URLs, they do change from
time to time. One possible effort to reduce API requests would be to store these URLs and
expire them or periodically refresh them.

The first of these is the one we want, and to get that, assuming the JSON string is in "response":

JSON.parse(response)["properties"]["forecast"]
This URL is then called to get the forecast data.

The forecast response is also formatted as JSON.

The relevant part of the response is in the ["properties"]["periods"] array, which contains one or more
objects with the following fields enumerating the name of the period, forecast temperature,
whether it's for day or night time, chance of precipitation, wind speed and direction,
an icon, short and detailed forecasts.

We're storing the entire periods array in the ZipCodes table in the forecast_data column,
along with the last_fetched_at time.

When a forecast is requested, if the last_fetched_at time is less than 30 minutes ago,
we return the cached forecast_data instead of calling the API again.
