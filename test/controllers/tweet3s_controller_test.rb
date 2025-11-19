require "test_helper"

class Tweet3sControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tweet3 = tweet3s(:one)
  end

  test "should get index" do
    get tweet3s_url
    assert_response :success
  end

  test "should get new" do
    get new_tweet3_url
    assert_response :success
  end

  test "should create tweet3" do
    assert_difference("Tweet3.count") do
      post tweet3s_url, params: { tweet3: { content: @tweet3.content, title: @tweet3.title } }
    end

    assert_redirected_to tweet3_url(Tweet3.last)
  end

  test "should show tweet3" do
    get tweet3_url(@tweet3)
    assert_response :success
  end

  test "should get edit" do
    get edit_tweet3_url(@tweet3)
    assert_response :success
  end

  test "should update tweet3" do
    patch tweet3_url(@tweet3), params: { tweet3: { content: @tweet3.content, title: @tweet3.title } }
    assert_redirected_to tweet3_url(@tweet3)
  end

  test "should destroy tweet3" do
    assert_difference("Tweet3.count", -1) do
      delete tweet3_url(@tweet3)
    end

    assert_redirected_to tweet3s_url
  end
end
