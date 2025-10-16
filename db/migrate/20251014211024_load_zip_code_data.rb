require "csv"

class LoadZipCodeData < ActiveRecord::Migration[8.0]
  def up
    count = 0
    accepted = 0
    rejected = 0
    CSV.foreach(Rails.root.join("data/zip_code_database.csv"), headers: true) do |row|
      if row["country"] != "US"
        puts "Skipping non-US zip code #{row['zip']} (#{row['country']})"
        rejected += 1
        next
      end
      if row["latitude"].blank? || row["longitude"].blank? || row["latitude"].to_f == 0 || row["longitude"].to_f == 0
        puts "Skipping zip code #{row['zip']} with missing/invalid lat/lon"
        rejected += 1
        next
      end
      z = ZipCode.create(
        zip_code: row["zip"],
        city: row["primary_city"],
        state: row["state"],
        latitude: row["latitude"],
        longitude: row["longitude"]
      )
      if z.valid?
        puts "+ #{z.zip_code} #{z.city}, #{z.state} (#{z.latitude}, #{z.longitude})"
        accepted += 1
      else
        print "F #{z.zip_code} - #{z.errors.full_messages.join(", ")}\n"
        rejected += 1
      end
      count += 1
    end
    puts "Loaded #{count} zip codes (#{accepted} accepted, #{rejected} rejected)"
  end

  def down
    ZipCode.delete_all
  end
end
