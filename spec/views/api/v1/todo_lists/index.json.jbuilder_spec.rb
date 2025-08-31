#frozen_string_literal: true

require 'rails_helper'

RSpec.describe "api/v1/todo_lists/index.json.jbuilder", type: :view do
  let!(:todo_lists) { create_list(:todo_list, 2) }

  it "renders all todo_lists" do
    assign(:todo_lists, todo_lists)

    render

    json = JSON.parse(rendered)
    expect(json.size).to eq(2)
    expect(json.map { |t| t["id"] }).to match_array(todo_lists.map(&:id))
  end
end
