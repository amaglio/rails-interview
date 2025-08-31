require 'rails_helper'

RSpec.describe TodoList, type: :model do
  describe "validations" do
    it "is valid with a name" do
      todo_list = TodoList.new(name: "My Tasks")
      expect(todo_list).to be_valid
    end

    it "is invalid without a name" do
      todo_list = TodoList.new(name: nil)
      expect(todo_list).not_to be_valid
      expect(todo_list.errors[:name]).to include("can't be blank")
    end
  end

  describe "associations" do
    it "can have many todo_items" do
      todo_list = TodoList.create!(name: "Shopping")
      todo_item1 = todo_list.todo_items.create!(description: "Learn JS" )
      todo_item2 = todo_list.todo_items.create!(description: "Learn Python" )

      expect(todo_list.todo_items).to include(todo_item1, todo_item2)
      expect(todo_list.todo_items.count).to eq(2)
    end

    it "destroys associated todo_items when deleted" do
      todo_list = TodoList.create!(name: "Chores")
      todo_list.todo_items.create!(description: "Clean kitchen" )

      expect { todo_list.destroy }.to change { TodoItem.count }.by(-1)
    end
  end
end
