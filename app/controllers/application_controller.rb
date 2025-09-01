# frozen_string_literal: true

class ApplicationController < ActionController::Base
  protect_from_forgery with: :null_session

  rescue_from ActionController::UnknownFormat, with: :raise_not_found
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  def raise_not_found
    raise ActionController::RoutingError, 'Not supported format'
  end

  private

  def not_found
    render json: { error: 'Resource not found' }, status: :not_found
  end
end
