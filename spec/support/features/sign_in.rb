module Features
  PASSWORD = "a long test password".freeze

  def sign_in
    sign_in_as "person@example.com"
  end

  def sign_in_as(email)
    User.create!(email: email, password: PASSWORD)
    visit root_path
    fill_in "Email", with: email
    fill_in "Password", with: PASSWORD
    click_on "Sign in"
  end
end
