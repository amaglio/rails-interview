# frozen_string_literal: true

module LoadTodoItem
  extend ActiveSupport::Concern

  class_methods do
    def has_todo_item(**options) # rubocop:disable Naming/PredicateName
      before_action :set_todo_item, **options
    end
  end

  private

  def set_todo_item
    raise 'LoadTodoList must be included before LoadTodoItem' unless defined?(@todo_list)

    @todo_item = @todo_list.todo_items.find(params[:id])
  end
end
