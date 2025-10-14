
# 'net/http' used to query websites
require 'net/http'

# 'json' used to parse data into and out-of JSON format
require 'json'

class TemperaturesController < ApplicationController
	def new
		# this will render the page
	end

	def create
		api_key = ENV['OPENWEATHER_API_KEY']
		url = URI("https://api.openweathermap.org/data/2.5/weather?q=Brighton&appid=#{api_key}&units=metric")

		response = Net::HTTP.get(url)
		data = JSON.parse(response)

		if data['main'] && data['main']['temp']
			@temperature = data['main']['temp']

			# Save the record
			TemperatureRecord.create!(
				temperature: @temperature,
				recorded_at: Time.current
			)

			redirect_to root_path(temperature: @temperature), notice: "Current temperature in Brighton: #{@temperature}°C"
		else
			redirect_to root_path, alert: "Failed to fetch temperature. Please try again."
		end

		# render :new
	end
end
