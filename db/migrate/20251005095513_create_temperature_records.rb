class CreateTemperatureRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :temperature_records do |t|
      t.float :temperature
      t.datetime :recorded_at

      t.timestamps
    end
  end
end
