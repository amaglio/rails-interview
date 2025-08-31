# frozen_string_literal: true
require 'rails_helper'

RSpec.describe TodoList, type: :model do
  describe "validations" do
    it "is valid with a name" do
      todo_list = build(:todo_list)
      expect(todo_list).to be_valid
    end

    it "is invalid without a name" do
      todo_list = build(:todo_list, name: nil)
      expect(todo_list).not_to be_valid
      expect(todo_list.errors[:name]).to include("can't be blank")
    end
  end

  describe "associations" do
    it "can have many todo_items" do
      todo_list = create(:todo_list)
      todo_item1 = create(:todo_item, todo_list: todo_list, description: "Learn JS")
      todo_item2 = create(:todo_item, todo_list: todo_list, description: "Learn Python")

      expect(todo_list.todo_items).to include(todo_item1, todo_item2)
      expect(todo_list.todo_items.count).to eq(2)
    end

    it "destroys associated todo_items when deleted" do
      todo_list = create(:todo_list)
      create(:todo_item, todo_list: todo_list, description: "Clean kitchen")

      expect { todo_list.destroy }.to change { TodoItem.count }.by(-1)
    end
  end
end
