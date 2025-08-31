#frozen_string_literal: true

require 'rails_helper'

RSpec.describe TodoItem, type: :model do
  let(:todo_list) { create(:todo_list) }

  describe 'associations' do
    it 'belongs to a todo_list' do
      item = TodoItem.new(description: "Test", completed: false, todo_list: todo_list)
      expect(item.todo_list).to eq(todo_list)
    end
  end

  describe 'validations' do
    it 'is valid with a description and completed boolean' do
      item = TodoItem.new(description: "Test", completed: true, todo_list: todo_list)
      expect(item).to be_valid
    end

    it 'is invalid without a description' do
      item = TodoItem.new(description: nil, completed: true, todo_list: todo_list)
      expect(item).not_to be_valid
      expect(item.errors[:description]).to include("can't be blank")
    end

    it 'is invalid if completed is nil' do
      item = TodoItem.new(description: "Test", completed: nil, todo_list: todo_list)
      expect(item).not_to be_valid
      expect(item.errors[:completed]).to include("is not included in the list")
    end
  end
end
