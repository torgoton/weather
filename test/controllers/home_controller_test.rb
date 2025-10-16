require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get home_index_url
    assert_response :success
    assert_dom "title", "Weather"
    assert_dom "input[name='location']"
    assert_dom "input[type='submit'][value='Find Weather']"
  end

  test "short number in location field shows error" do
    post home_find_url, params: { location: "123" }
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end

  test "long number in location field shows error" do
    post home_find_url, params: { location: "123456" }
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end

  test "non-numeric location field shows error" do
    post home_find_url, params: { location: "abcde" }
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end

  test "blank location field shows error" do
    post home_find_url, params: { location: "" }
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end

  test "alpha before numeric location field shows error" do
    post home_find_url, params: { location: "ab123" }
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end

  test "alpha after numeric location field shows error" do
    post home_find_url, params: { location: "123ab" }
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end
  test "valid location field does not show error" do
    post home_find_url, params: { location: "55337" }
    assert_not_dom ".error"
    assert_redirected_to home_index_url(location: "55337")
  end

  test "unknown zip code shows error" do
    post home_find_url, params: { location: "99999" }
    assert_response :success
    assert_dom ".error", "ZIP code 99999 not found in database."
  end

  test "good zip code shows forecast data" do
    get home_index_url(location: "55337")
    assert_response :success
    assert_dom ".forecast"
  end

  test "unknown zip in URL shows error" do
    get home_index_url(location: "99999")
    assert_response :success
    assert_dom ".error", "ZIP code 99999 not found in database."
  end

  test "invalid zip in URL shows error" do
    get home_index_url(location: "abcde")
    assert_response :success
    assert_dom ".error", "Location must be a valid 5-digit ZIP code."
  end
end
