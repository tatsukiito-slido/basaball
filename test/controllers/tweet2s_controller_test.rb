require "test_helper"

class Tweet2sControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get tweet2s_index_url
    assert_response :success
  end

  test "should get new" do
    get tweet2s_new_url
    assert_response :success
  end

  test "should get create" do
    get tweet2s_create_url
    assert_response :success
  end
end
