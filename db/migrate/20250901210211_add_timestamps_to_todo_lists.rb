class AddTimestampsToTodoLists < ActiveRecord::Migration[7.0]
  def change
    add_timestamps :todo_lists, null: false, default: -> { 'CURRENT_TIMESTAMP' }
  end
end
