#frozen_string_literal: true

# frozen_string_literal: true

class TodoItemsBatchesController < ApplicationController
  before_action :set_todo_list

  def create
    MarkAllDoneJob.perform_later(@todo_list.id)

    respond_to do |format|
      format.turbo_stream { head :ok }
      format.json         { head :accepted }
    end
  end

  private

  def set_todo_list
    @todo_list = TodoList.find(params[:todo_list_id])
  end
end
