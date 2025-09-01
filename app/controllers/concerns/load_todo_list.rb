# frozen_string_literal: true

module LoadTodoList
  extend ActiveSupport::Concern

  class_methods do
    def has_todo_list(**options) # rubocop:disable Naming/PredicateName
      before_action :set_todo_list, **options
    end
  end

  private

  def set_todo_list
    @todo_list = TodoList.find(params[:todo_list_id] || params[:id])
  end
end
