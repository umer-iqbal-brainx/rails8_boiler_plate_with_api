module Api
  module V1
    class Sessions < Api::V1::ApiController
      # allow_unauthenticated_access only: :create

      def create
        user = User.find_by(email: params[:email])
        if user&.authenticate(params[:password])
          session = start_new_session_for user
          render json: { authorization_token: session.authorization_token, user: user }, status: :created
        else
          render json: { error: 'Invalid email or password' }, status: :unauthorized
        end
      end

      def destroy
        Current.session.destroy
        render json: { message: 'Logged out successfully' }, status: :unauthorized
      end
    end
  end
end
