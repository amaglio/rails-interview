# frozen_string_literal: true

RSpec.shared_examples 'returns status code' do |expected_status|
  it "returns status code #{expected_status}" do
    expect(response).to have_http_status(expected_status)
  end
end
