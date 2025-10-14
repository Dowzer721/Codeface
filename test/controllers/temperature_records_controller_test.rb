require "test_helper"

class TemperatureRecordsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get temperature_records_index_url
    assert_response :success
  end
end
