require 'test_helper'

class CalendarControllerTest < ActionController::TestCase
  test "does not link to the defunct bahaidate.today domain" do
    get :index
    assert_response :success
    assert_select "a[href*=?]", "bahaidate.today", count: 0
  end

  test "links to bahai.org's calendar for the current date" do
    get :index
    assert_select "a[href=?]", "https://www.bahai.org/action/devotional-life/calendar", count: 1
  end
end
