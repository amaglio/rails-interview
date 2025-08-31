#frozen_string_literal: true

require 'rails_helper'

RSpec.describe "api/v1/todo_items/_todo_item.json.jbuilder", type: :view do
  let(:todo_item) { create(:todo_item, description: "Learn Rails", completed: false) }

  it "renders the todo_item JSON correctly" do
    render partial: "api/v1/todo_items/todo_item", locals: { todo_item: todo_item }

    json = JSON.parse(rendered)
    expect(json["id"]).to eq(todo_item.id)
    expect(json["description"]).to eq(todo_item.description)
    expect(json["completed"]).to eq(todo_item.completed)
    expect(json["todo_list_id"]).to eq(todo_item.todo_list_id)
  end
end
