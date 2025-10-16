# ZIP Code Data

Since this app searches for weather by ZIP code, it's important to know which ZIP codes are valid.

We're using the free zip_code_database.csv from https://www.unitedstateszipcodes.org/.

From that, we use these fields:
* zip - to see if a ZIP code is valid at all
* primary_city - to display the city name
* state - to display the state abbreviation
* country - to ensure it's in the US and not a military post office
* latitude, longitude - to get the coordinates for the weather API

The CSV is imported into the zip_codes table via a Rails migration.
