class CreateZipCodes < ActiveRecord::Migration[8.0]
  def change
    create_table :zip_codes do |t|
      t.string :zip_code
      t.string :city
      t.string :state
      t.float :latitude
      t.float :longitude
      t.json :forecast_data
      t.datetime :last_fetched_at
      t.timestamps
    end
    add_index :zip_codes, :zip_code, unique: true
  end
end
