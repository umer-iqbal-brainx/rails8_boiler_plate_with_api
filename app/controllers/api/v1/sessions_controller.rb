module Api
  module V1
    class SessionsController < Api::V1::ApiController
      allow_unauthenticated_access(only: :create)

      api :POST, "session", "User login"
      example <<~EOS
        HEADERS: {
          "Content-Type": "application/json",
          "app-platform":"android"
          "app-version": "1"
        }
      EOS
      error 422, "Unprocessable Entity"
      description "Authorization not required, It will return access-token, client, uid in header, which required for authorization"
      param :email_address, String, required: true
      param :password, String, required: true
      param :app_platform, String, desc: "#{Session.app_platforms.keys}", required: true
      param :app_version, String, desc: "1", required: true

      returns code: 201, desc: "User object with authorization_token"

      def create
        return render(json: { error: I18n.t("authentication.incorrect_credentials") }, status: :unauthorized) unless  user = User.authenticate_by(params.permit(:email_address, :password))
        return render(json: { error: I18n.t("authentication.please_confirm_email_first") }, status: :unauthorized) unless user.active?

        start_new_api_session_for(user)
        render json: { authorization_token: Current.session.authorization_token, user: user }, status: :created
      end

      api :DELETE, "session", "Logout"
      example <<~EOS
        HEADERS: {
          "Content-Type": "application/json",
          "app-platform":"android"
          "app-version": "1"
        }
      EOS
      error 422, "Unprocessable Entity"
      param :authorization_token, String, required: true
      returns code: 401, desc: "sign out message"

      def destroy
        terminate_session
        render json: { message: I18n.t("authentication.sign_out") }, status: :ok
      end
    end
  end
end
