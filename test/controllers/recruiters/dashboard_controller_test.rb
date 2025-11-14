require "test_helper"

class Recruiters::DashboardControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get recruiters_dashboard_index_url
    assert_response :success
  end
end
