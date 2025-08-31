# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "TodoItemsBatches", type: :request do
  let(:todo_list) { create(:todo_list) }
  let!(:todo_items) { create_list(:todo_item, 3, todo_list: todo_list, completed: false) }

  describe "POST /todolists/:todo_list_id/todo_items_batches" do
    context "when marking all todo_items as completed" do
      before {
        ActiveJob::Base.queue_adapter.enqueued_jobs.clear
        post todo_list_todo_items_batches_path(todo_list), headers: json_headers
      }

      it "enqueues a MarkAllDoneJob" do
        expect(MarkAllDoneJob).to have_been_enqueued.with(todo_list.id)
      end

      include_examples "returns status code", 202
    end
  end
end