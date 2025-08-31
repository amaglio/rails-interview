module ErrorHandler
  extend ActiveSupport::Concern

  included do
    rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
    rescue_from ActiveRecord::RecordInvalid, with: :record_invalid
  end

  private

  def record_not_found(exception)
    render json: { 
      error: "Record not found", 
      message: exception.message 
    }, status: :not_found
  end

  def record_invalid(exception)
    render json: { 
      errors: exception.record.errors 
    }, status: :unprocessable_entity
  end

  def render_validation_errors(record)
    render json: { 
      errors: record.errors 
    }, status: :unprocessable_entity
  end
end