module Api
  module V1
    class PasswordsController < Api::V1::ApiController
      allow_unauthenticated_access
      before_action :set_user_by_token, only: :update

      api :POST, "passwords", "Send password change request"
      example <<~EOS
        HEADERS: {
          "Content-Type": "application/json",
          "app-platform":"android"
          "app-version": "1"
        }
      EOS
      error 422, "Unprocessable Entity"
      description "Authorization not required"
      param :email_address, String, required: true

      returns code: 201, desc: "With success message"

      def create
        user = User.find_by(email_address: params[:email_address])

        if user.present?
          if user.provider.blank?
            PasswordsMailer.reset(user).deliver_now
            render_resource({ message: I18n.t('authentication.reset_instruction_sent') }, 201)
          else
            render_resource({ message: I18n.t('session.try_with_google_or_facebook') }, :unprocessable_entity)
          end
        else
          render_resource({ message: I18n.t('session.email_is_not_valid') }, :unprocessable_entity)
        end
      end

      api :PUT, "passwords/:token", "update password"
      example <<~EOS
        HEADERS: {
          "Content-Type": "application/json",
          "app-platform":"android"
          "app-version": "1"
        }
      EOS
      error 422, "Unprocessable Entity"
      description "Authorization not required"
      param :token, String, required: true
      param :password, String, required: true
      param :password_confirmation, String, required: true

      returns code: 201, desc: "With success message"

      def update
        if @user.update(params.permit(:password, :password_confirmation))
          render_resource({ message: I18n.t('authentication.password_reset') }, 201)
        else
          render_resource({ message: I18n.t('authentication.password_not_match') }, :unprocessable_entity)
        end
      end

      private

      def set_user_by_token
        @user = User.find_by_password_reset_token!(params[:token])
      rescue ActiveSupport::MessageVerifier::InvalidSignature
        render_resource({ message: I18n.t('authentication.password_reset_link_expire') }, :unprocessable_entity)
      end
    end
  end
end
