require 'rails_helper'

feature 'User sees own todos' do
  scenario 'doesnt see others todos' do
    owner = User.create!(email: "someone_else@example.com", password: Features::PASSWORD)
    owner.todos.create!(title: "Buy Milk")
    sign_in_as "someone@example.com"
    expect(page).not_to display_todo "Buy Milk"
  end
end
