# frozen_string_literal: true

class TodoItemsBatchesController < ApplicationController
  before_action :set_todo_list

  def create
    ::TodoItems::BatchProcessor.new(@todo_list).mark_all_completed_async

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
