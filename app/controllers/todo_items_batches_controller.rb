#frozen_string_literal: true

class TodoItemsBatchesController < ApplicationController
  before_action :set_todo_list

  def create
    MarkAllDoneJob.perform_later(@todo_list.id)

    respond_to do |format|
      format.turbo_stream { head :accepted }
      format.json         { head :accepted }
      format.html         { head :accepted } # no redirige más
    end
  end

  private

  def set_todo_list
    @todo_list = TodoList.find(params[:todo_list_id])
  end
end
