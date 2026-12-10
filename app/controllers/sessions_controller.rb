class SessionsController < ApplicationController
  skip_before_action :authenticate, only: %i[new create]
  rate_limit to: 10, within: 3.minutes, only: :create

  def new
  end

  def create
    credentials = params.expect(session: %i[email password])
    @email = credentials[:email]

    if (user = User.authenticate_by(email: @email, password: credentials[:password]))
      sign_in(user)
      redirect_to root_path, status: :see_other
    else
      flash.now[:alert] = "Email or password is incorrect."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    reset_session
    redirect_to new_session_path, status: :see_other
  end
end
