require "rails_helper"

RSpec.feature "Account access" do
  scenario "a visitor registers, signs out and signs back in to their list" do
    visit root_path
    click_on "Create an account"
    fill_in "Email", with: "person@example.com"
    fill_in "Password", with: Features::PASSWORD
    click_on "Create account"

    expect(page).to have_text("No todos yet.")
    create_todo("Buy milk")
    click_on "Sign out"
    visit root_path

    expect(page).to have_current_path(new_session_path)
    expect(page).not_to display_todo("Buy milk")
    fill_in "Email", with: "PERSON@example.com"
    fill_in "Password", with: Features::PASSWORD
    click_on "Sign in"

    expect(page).to display_todo("Buy milk")
  end

  scenario "knowing the email does not grant access" do
    User.create!(email: "person@example.com", password: Features::PASSWORD)
    visit root_path
    fill_in "Email", with: "person@example.com"
    fill_in "Password", with: "an incorrect password"
    click_on "Sign in"

    expect(page).to have_text("Email or password is incorrect.")
    visit root_path
    expect(page).to have_current_path(new_session_path)
  end
end
