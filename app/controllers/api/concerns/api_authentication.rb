module Api
  module Concerns
    module ApiAuthentication
      extend ActiveSupport::Concern

      def start_new_api_session_for(user)
        return user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip,
                                     authorization_token: "#{user.id}#{SecureRandom.base64(64).tr('+/=', '-_')}")
      end

      def terminate_api_session
        session = Session.find_by(authorization_token: params[:authorization_token])
        if session.present?
          session.destroy
        else
          render json: { message: I18n.t('authentication.user_already_logout') }, status: :unauthorized
        end
      end

      private

      def authenticate_api_request
        token = params[:authorization_token]
        session = Session.find_by(authorization_token: token)
        if session
          @current_user = session.user
        else
          render json: { error: I18n.t('authentication.token_expire') }, status: :unauthorized
        end
      end
    end
  end
end
