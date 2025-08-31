#frozen_string_literal: true

require 'rails_helper'

RSpec.describe "api/v1/todo_lists/show.json.jbuilder", type: :view do
  let(:todo_list) { create(:todo_list, name: "My List") }

  it "renders the todo_list JSON correctly" do
    assign(:todo_list, todo_list)

    render

    json = JSON.parse(rendered)
    expect(json["id"]).to eq(todo_list.id)
    expect(json["name"]).to eq(todo_list.name)
  end
end
