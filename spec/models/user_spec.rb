require "rails_helper"

RSpec.describe User do
  it "requires a distinct normalized email" do
    User.create!(email: " Person@example.com ", password: Features::PASSWORD)
    duplicate = User.new(email: "PERSON@example.com", password: Features::PASSWORD)

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:email]).to include("has already been taken")
  end

  it "validates email format and password length" do
    user = User.new(email: "not an email", password: "short")
    expect(user).not_to be_valid
    expect(user.errors).to include(:email, :password)
  end

  it "rejects whitespace-only passwords, even at the minimum length" do
    user = User.new(email: "person@example.com", password: "   ")

    expect(user).not_to be_valid
    expect(user.errors.of_kind?(:password, :too_short)).to be(true)

    user.password = " " * 12
    expect(user).not_to be_valid
    expect(user.errors.of_kind?(:password, :blank)).to be(true)
  end
end
