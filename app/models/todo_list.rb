# frozen_string_literal: true

class TodoList < ApplicationRecord
  validates :name, presence: true
  has_many :todo_items, dependent: :destroy
end
