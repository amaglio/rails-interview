# frozen_string_literal: true

class HealthController < ActionController::API
  def show
    services = check_services

    if request.format.json?
      render json: services
    else
      render html: render_html_view(services).html_safe # rubocop:disable Rails/OutputSafety
    end
  end

  private

  def check_services
    {
      status: 'ok',
      timestamp: Time.current.iso8601,
      services: {
        database: check_database,
        redis: check_redis,
        storage: check_storage,
        sidekiq: check_sidekiq
      },
      version: {
        ruby: RUBY_VERSION,
        rails: Rails.version
      }
    }
  end

  def check_sidekiq
    processes = Sidekiq::ProcessSet.new
    if processes.size.positive?
      { status: 'healthy', message: "#{processes.size} Sidekiq process(es) running" }
    else
      { status: 'unhealthy', message: 'No Sidekiq processes running' }
    end
  rescue StandardError => e
    { status: 'unhealthy', message: "Sidekiq check failed: #{e.message}" }
  end

  def check_database
    ActiveRecord::Base.connection.execute('SELECT 1')
    { status: 'healthy', message: 'Database connection successful' }
  rescue StandardError => e
    { status: 'unhealthy', message: e.message }
  end

  def check_redis
    require 'redis'
    redis = Redis.new(url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/0'))
    redis.ping # return "PONG" is successful

    { status: 'healthy', message: 'Redis connection successful' }
  rescue StandardError => e
    { status: 'unhealthy', message: "Redis connection failed: #{e.message}" }
  end

  def check_storage
    # Test actual file system storage, not just database
    storage_path = Rails.root.join('tmp/storage_health_check')
    test_content = "health_check_#{Time.current.to_i}"

    # Write test file
    File.write(storage_path, test_content)

    # Read test file
    read_content = File.read(storage_path)

    # Clean up
    File.delete(storage_path)

    if read_content == test_content
      { status: 'healthy', message: 'File system storage read/write successful' }
    else
      { status: 'unhealthy', message: 'File system storage content mismatch' }
    end
  rescue StandardError => e
    # Clean up on error
    FileUtils.rm_f(storage_path)
    { status: 'unhealthy', message: "Storage error: #{e.message}" }
  end

  def render_html_view(services)
    <<~HTML
      <!DOCTYPE html>
      <html>
      <head>
        <title>AMM intervier - Health Status</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
          .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
          h1 { color: #2c3e50; margin-bottom: 30px; }
          .status { padding: 15px; border-radius: 5px; margin: 10px 0; }
          .healthy { background: #d4edda; border-left: 4px solid #28a745; }
          .unhealthy { background: #f8d7da; border-left: 4px solid #dc3545; }
          .service-name { font-weight: bold; color: #495057; }
          .timestamp { color: #6c757d; font-size: 14px; }
          .version { background: #e9ecef; padding: 15px; border-radius: 5px; margin-top: 20px; }
        </style>
      </head>
      <body>
        <div class="container">
          <h1>🏥 AMM interview Health Status</h1>
      #{'    '}
          <div class="status healthy">
            <strong>Overall Status:</strong> OK
            <div class="timestamp">Last checked: #{services[:timestamp]}</div>
          </div>

          <h2>Services</h2>
          #{services[:services].map { |name, service| render_service_status(name, service) }.join}

          <div class="version">
            <h3>Version Information</h3>
            <div><strong>Ruby:</strong> #{services[:version][:ruby]}</div>
            <div><strong>Rails:</strong> #{services[:version][:rails]}</div>
          </div>
        </div>
      </body>
      </html>
    HTML
  end

  def render_service_status(name, service)
    css_class = service[:status] == 'healthy' ? 'healthy' : 'unhealthy'
    <<~HTML
      <div class="status #{css_class}">
        <div class="service-name">#{name.to_s.capitalize}</div>
        <div>Status: <strong>#{service[:status]}</strong></div>
        <div>#{service[:message]}</div>
      </div>
    HTML
  end
end
