# frozen_string_literal: true
module Api
  module Concerns
    module ActAsApiRequest
      extend ActiveSupport::Concern

      included do
        # skip_before_action :verify_authenticity_token => Uncomment it when you want to support api for mobile team
        before_action :skip_session_storage
        before_action :check_json_request
      end

      def check_json_request
        return if request.format.json?

        render json: { error: 'Invalid content type header' }, status: :not_acceptable
      end

      def skip_session_storage
        # Devise stores the cookie by default, so in api requests, it is disabled
        # http://stackoverflow.com/a/12205114/2394842
        request.session_options[:skip] = true
      end

      def render_resource(resource, status = 200)
        render json: resource, status: status
      end

      def render_resource_with_msg(msg, key, resource)
        render json: { message: msg, "#{key}": resource }
      end

      def render_resource_error(resource, status = 422)
        render_error(status, resource.errors.full_messages.join(", "))
      end

      def render_message(message, status = 200)
        response = {
          message: message
        }
        render json: response, status: status
      end

      def render_error(status, message, _data = nil)
        response = {
          error: message
        }
        render json: response, status: status
      end

      def request_content_type
        request.content_type
      end

      def pagy_meta(pagy)
        {
          current_page: pagy.page,
          total_pages: pagy.pages,
          per_page: pagy.items,
          total_count: pagy.count
        }
      end
    end
  end
end


