class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
  end

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for user
      if Current.session.user.active?
        redirect_to after_authentication_url, notice: t('authentication.sign_in_success')
      else
        terminate_session
        redirect_to new_session_url, alert: t('authentication.please_confirm_email_first')
      end
    else
      redirect_to new_session_url, alert: t('authentication.incorrect_credentials')
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_url, notice: t('authentication.sign_out')
  end
end
