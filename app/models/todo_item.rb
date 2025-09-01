# frozen_string_literal: true

class TodoItem < ApplicationRecord
  belongs_to :todo_list

  validates :description, presence: true
  validates :completed, inclusion: { in: [true, false] }
end
