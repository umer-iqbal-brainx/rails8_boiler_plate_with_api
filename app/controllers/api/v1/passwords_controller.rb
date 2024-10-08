module Api
  module V1
    class PasswordsController < Api::V1::ApiController
      before_action :set_user_by_token, only: %i[ update ]

      def create
        if user = User.find_by(email_address: params[:email_address])
          PasswordsMailer.reset(user).deliver_later
        end
        render_resource({ message: I18n.t('authentication.reset_instruction_sent') }, 200)
      end

      def update
        if @user.update(params.permit(:password, :password_confirmation))
          render_resource({ message: I18n.t('authentication.password_reset') }, 200)
        else
          render_resource({ message: I18n.t('authentication.password_not_match') }, :unprocessable_entity)
        end
      end

      private

      def set_user_by_token
        @user = User.find_by_password_reset_token!(params[:token])
      rescue ActiveSupport::MessageVerifier::InvalidSignature
        render_resource({ message: I18n.t('authentication.password_reset_link_expire')}, :unprocessable_entity)
      end
    end
  end
end
