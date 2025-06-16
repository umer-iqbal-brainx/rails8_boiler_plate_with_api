module Api
  module V1
    class RegistrationsController < Api::V1::ApiController
      allow_unauthenticated_access(only: %i[create])
      rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

      api :POST, "registrations", "Create User account"
      example <<~EOS
        HEADERS: {
          "Content-Type": "application/json",
          "app-platform":"android"
          "app-version": "1"
        }
      EOS
      error 422, "Unprocessable Entity"
      description "It will return access-token, client, uid in header, which required for authorization"
      param :email_address, String, required: true
      param :password, String, required: true
      param :name, String, required: true
      param :country, String, required: true
      param :app_platform, String, desc: "#{Session.app_platforms.keys}", required: true
      param :app_version, String, desc: "1", required: true
      returns code: 201, desc: "User object with authorization_token"

      def create
        user = User.new(user_params)
        return render json: { alert: user.errors.full_messages.to_sentence }, status:  442 unless user.save

        start_new_api_session_for user
        render json: { authorization_token: Current.session.authorization_token, user: user }, status: :ok
      end

      private

      def user_params
        params.permit(:email_address, :password, :name, :country)
      end
    end
  end
end