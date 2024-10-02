class RegistrationsController < ApplicationController
  allow_unauthenticated_access(only: %i[new create])
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
    redirect_to root_url if authenticated?
  end

  def create
    user = User.new(user_params)
    if user.save
      start_new_session_for user
      redirect_to after_authentication_url, notice: "Account created successfully!"
    else
      redirect_to new_session_url, alert: user.errors.full_messages.to_sentence
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_url, notice: "Logged out successfully."
  end

  private

  def user_params
    params.permit(:email_address, :password, :name, :country)
  end
end