# frozen_string_literal: true

module RequestSpecHelper
  def json_headers
    { 'ACCEPT' => 'application/json' }
  end

  def json
    JSON.parse(response.body)
  end
end
