# frozen_string_literal: true
require 'rails_helper'

RSpec.describe MarkAllDoneJob, type: :job do
  let(:todo_list) { create(:todo_list) }
  let!(:todo_items) { create_list(:todo_item, 3, todo_list: todo_list, completed: false) }

  before do
    ActiveJob::Base.queue_adapter = :test
  end

  describe "enqueueing the job" do
    it "enqueues the job" do
      expect {
        MarkAllDoneJob.perform_later(todo_list.id)
      }.to have_enqueued_job(MarkAllDoneJob).with(todo_list.id)
    end
  end

  describe "#perform" do
    it "marks all todo_items as completed" do

      MarkAllDoneJob.perform_now(todo_list.id)

      todo_items.each do |item|
        expect(item.reload.completed).to be true
      end
    end
  end
end
