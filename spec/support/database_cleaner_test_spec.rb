require 'rails_helper'

RSpec.describe "DatabaseCleaner integration test" do
  context "normal test without JS" do
    it "creates records and cleans after the example" do

      expect(TodoList.count).to eq(0)
      expect(TodoItem.count).to eq(0)

      list = create(:todo_list)
      create(:todo_item, todo_list: list)

      expect(TodoList.count).to eq(1)
      expect(TodoItem.count).to eq(1)
    end

    it "database should be empty at the start of a new example" do
      expect(TodoList.count).to eq(0)
      expect(TodoItem.count).to eq(0)
    end
  end

  context "test with JS: true", js: true do
    it "creates records and cleans with truncation strategy" do
      expect(TodoList.count).to eq(0)

      list = create(:todo_list)
      create(:todo_item, todo_list: list)

      expect(TodoList.count).to eq(1)
      expect(TodoItem.count).to eq(1)
    end

    it "database should be empty at the start of the next JS test" do
      expect(TodoList.count).to eq(0)
      expect(TodoItem.count).to eq(0)
    end
  end
end