module RequestSpecHelper
  def json_headers
    { "ACCEPT" => "application/json" }
  end

  def json
    JSON.parse(response.body)
  end
end