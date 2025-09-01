# frozen_string_literal: true

module ErrorHandler
  extend ActiveSupport::Concern

  included do
    rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
    rescue_from ActiveRecord::RecordInvalid, with: :record_invalid
    rescue_from ActionController::ParameterMissing, with: :parameter_missing
    rescue_from ActionController::UnknownFormat, with: :raise_not_found
  end

  private

  def raise_not_found
    raise ActionController::RoutingError, 'Not supported format'
  end

  def record_not_found(exception)
    if Rails.env.production?
      render json: { error: 'Record not found' }, status: :not_found
    else
      render json: {
        error: 'Record not found',
        message: exception.message
      }, status: :not_found
    end
  end

  def record_invalid(exception)
    if Rails.env.production?
      render json: { error: 'Invalid record' }, status: :unprocessable_entity
    else
      render json: { errors: exception.record.errors }, status: :unprocessable_entity
    end
  end

  def render_validation_errors(record)
    if Rails.env.production?
      render json: { error: 'Invalid request' }, status: :unprocessable_entity
    else
      render json: { errors: record.errors }, status: :unprocessable_entity
    end
  end

  def parameter_missing(exception)
    if Rails.env.production?
      render json: { error: 'Bad request' }, status: :bad_request
    else
      render json: { error: 'Bad request', message: exception.message }, status: :bad_request
    end
  end
end
