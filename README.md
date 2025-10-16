# README

## General Notes

This application's purpose is to demonstrate competency with Ruby and Rails.

The goal is an app that:
* accpets an address
* retrieves forecast data for the given address
  - required: current temperature
  - bonus: forecast high, low, extended
* display forecast data
* cache forecast details for 30 minutes by ZIP code
* display cache hit status

## To run locally
1. Check out this code
1. Install the Ruby version in .ruby-version
1. `bundle install`
1. Ensure you have a working PostgreSQL running
1. Create a database role named `weather` and grant it SUPERUSER
1. `cp env.sample .env.local` and edit as required
1. `. .env.local`
1. `rails db:migrate`
1. `rails s`
1. Open a browser to `localhost:3000`

## To use
Enter a ZIP code in the Location field and click Find.

The weather for that location should be displayed, along with an indicator showing whether the information was found in the application's cache.

Repeat as desired.

## Running tests
`rake test` to run unit tests. See test coverage by opening `coverage/index.html`.

## Design
See the `design/` folder for notes on API integrations.
