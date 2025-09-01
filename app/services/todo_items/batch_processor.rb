# frozen_string_literal: true

module TodoItems
  class BatchProcessor
    def initialize(todo_list)
      @todo_list = todo_list
    end

    def mark_all_completed_async
      MarkAllDoneJob.perform_later(@todo_list.id)
    end

    def mark_all_completed_sync
      @todo_list.todo_items.update_all(completed: true) # rubocop:disable Rails/SkipsModelValidations
    end
  end
end
