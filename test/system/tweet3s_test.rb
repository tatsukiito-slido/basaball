require "application_system_test_case"

class Tweet3sTest < ApplicationSystemTestCase
  setup do
    @tweet3 = tweet3s(:one)
  end

  test "visiting the index" do
    visit tweet3s_url
    assert_selector "h1", text: "Tweet3s"
  end

  test "should create tweet3" do
    visit tweet3s_url
    click_on "New tweet3"

    fill_in "Content", with: @tweet3.content
    fill_in "Title", with: @tweet3.title
    click_on "Create Tweet3"

    assert_text "Tweet3 was successfully created"
    click_on "Back"
  end

  test "should update Tweet3" do
    visit tweet3_url(@tweet3)
    click_on "Edit this tweet3", match: :first

    fill_in "Content", with: @tweet3.content
    fill_in "Title", with: @tweet3.title
    click_on "Update Tweet3"

    assert_text "Tweet3 was successfully updated"
    click_on "Back"
  end

  test "should destroy Tweet3" do
    visit tweet3_url(@tweet3)
    click_on "Destroy this tweet3", match: :first

    assert_text "Tweet3 was successfully destroyed"
  end
end
