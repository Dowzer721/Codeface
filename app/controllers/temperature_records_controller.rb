require 'csv'

class TemperatureRecordsController < ApplicationController
  def index
    @records = TemperatureRecord.order(created_at: :desc)

    respond_to do |format|
      format.html
      format.csv do
        send_data generate_csv(@records), filename: "temperature_records_#{Date.today}.csv"
      end
    end
  end
  
  def destroy_all
    TemperatureRecord.delete_all
	
	# Reset the ID sequence back to 1
	if ActiveRecord::Base.connection.adapter_name == "SQLite"
		ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name='temperature_records'")
	else
		# For PostgreSQL or MySQQL
		ActiveRecord::Base.connection.reset_pk_sequence!('temperature_records')
	end
	
    # Redirect to homepage agfter button press
	redirect_to root_path, notice: "All temperature records have been cleared and IDs have been reset."
  end

  private

  def generate_csv(records)
    CSV.generate(headers: true) do |csv|
      csv << %w[id temperature recorded_at created_at]
      records.each do |record|
        csv << [record.id, record.temperature, record.recorded_at, record.created_at]
      end
    end
  end
end
