module Api
  module Concerns
    module ApiAuthentication
      extend ActiveSupport::Concern

      def generate_authorization_token
        return "#{SecureRandom.base64(64).tr('+/=', '-_')}#{24}"
      end

      def start_new_session_for(user)
        return user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip,
                                     authorization_token: "#{user.id}#{SecureRandom.base64(64).tr('+/=', '-_')}")
      end
    end
  end
end
