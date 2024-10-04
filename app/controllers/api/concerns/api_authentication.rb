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
          render json: { message: 'User already logout' }, status: :unauthorized
        end
      end
    end
  end
end
