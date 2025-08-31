# frozen_string_literal: true
module Api
  module V1
    class BaseController < ActionController::API
      include ErrorHandler
      rescue_from ActionController::UnknownFormat, with: :raise_not_found

      private

      def raise_not_found
        raise ActionController::RoutingError.new('Not supported format')
      end
    end
  end
end
