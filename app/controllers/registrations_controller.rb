class RegistrationsController < ApplicationController
  skip_before_action :authenticate
  rate_limit to: 5, within: 3.minutes, only: :create

  def new
    @user = User.new
  end

  def create
    @user = User.new(params.expect(user: %i[email password]))

    if @user.save
      sign_in(@user)
      redirect_to root_path, status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  rescue ActiveRecord::RecordNotUnique
    @user.errors.add(:email, :taken)
    render :new, status: :unprocessable_content
  end
end
