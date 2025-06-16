module Api
  module V1
    class PostsController < Api::V1::ApiController

      def index
        render json: {success: "Auth token is working fine"}
      end
    end
  end
end
