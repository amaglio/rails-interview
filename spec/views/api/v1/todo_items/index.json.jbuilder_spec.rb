#frozen_string_literal: true

require 'rails_helper'

RSpec.describe "api/v1/todo_items/index.json.jbuilder", type: :view do
  let!(:todo_items) { create_list(:todo_item, 3) }

  it "renders all todo_items" do
    assign(:todo_items, todo_items)

    render

    json = JSON.parse(rendered)
    expect(json.size).to eq(3)
    expect(json.map { |t| t["id"] }).to match_array(todo_items.map(&:id))
  end
end
