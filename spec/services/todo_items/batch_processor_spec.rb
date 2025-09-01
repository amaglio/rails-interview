# frozen_string_literal: true

require 'rails_helper'

RSpec.describe TodoItems::BatchProcessor do
  let(:todo_list) { create(:todo_list) }
  let!(:todo_items) { create_list(:todo_item, 3, todo_list: todo_list, completed: false) }
  let(:processor) { described_class.new(todo_list) }

  describe '#mark_all_completed_async' do
    it 'enqueues MarkAllDoneJob' do
      # Permitimos que MarkAllDoneJob reciba perform_later
      allow(MarkAllDoneJob).to receive(:perform_later)

      # Ejecutamos el método que encola el job
      processor.mark_all_completed_async

      # Verificamos que el job fue encolado
      expect(MarkAllDoneJob).to have_received(:perform_later).with(todo_list.id)
    end
  end

  describe '#mark_all_completed_sync' do
    it 'marks all todo items as completed' do
      expect { processor.mark_all_completed_sync }
        .to change { todo_list.todo_items.where(completed: true).count }
        .from(0).to(3)
    end

    it 'does not create new todo items' do
      expect { processor.mark_all_completed_sync }
        .not_to(change { todo_list.todo_items.count })
    end
  end
end
