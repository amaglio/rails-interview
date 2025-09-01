# frozen_string_literal: true

class MarkAllDoneJob < ApplicationJob
  queue_as :default

  def perform(todo_list_id)
    todo_list = TodoList.find(todo_list_id)
    todo_list.todo_items.update_all(completed: true) # rubocop:disable Rails/SkipsModelValidations

    Turbo::StreamsChannel.broadcast_replace_to(
      "todo_list_#{todo_list.id}",
      target: 'todo_items',
      partial: 'todo_items/list',
      locals: { todo_items: todo_list.todo_items }
    )
  end
end
