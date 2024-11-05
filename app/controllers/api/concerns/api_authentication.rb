module Api
  module Concerns
    module ApiAuthentication
      extend ActiveSupport::Concern

      class_methods do
        def allow_unauthenticated_access(**options)
          skip_before_action :authenticate_api_request, **options
        end
      end

      private

      def authenticate_api_request
        Current.session = Session.find_by(authorization_token: params[:authorization_token])
        if Current.session.present?
          @current_user = Current.session.user

          unless @current_user.active?
            terminate_session
            render json: { error: I18n.t('authentication.please_confirm_email_first') }, status: :unauthorized
          end
        else
          render json: { error: I18n.t('authentication.token_expire') }, status: :unauthorized
        end
      end

      def start_new_api_session_for(user)
        Current.session = user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip,
                                                authorization_token: "#{user.id}#{SecureRandom.base64(64).tr('+/=', '-_')}",
                                                app_platform: params[:app_platform], app_version: params[:app_version])
      end

      def terminate_session
        Current.session.destroy
      end
    end
  end
end
