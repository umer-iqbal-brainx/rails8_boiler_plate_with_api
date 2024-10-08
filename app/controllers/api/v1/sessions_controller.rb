module Api
  module V1
    class SessionsController < Api::V1::ApiController

      def create
        user = User.find_by(email_address: params[:email])
        if user&.authenticate(params[:password])
          session = start_new_api_session_for user
          render json: { authorization_token: session.authorization_token, user: user }, status: :created
        else
          render json: { error: I18n.t('authentication.incorrect_credentials') }, status: :unauthorized
        end
      end

      def destroy
        terminate_api_session
        render json: { message: I18n.t('authentication.sign_out') }, status: :unauthorized
      end
    end
  end
end
