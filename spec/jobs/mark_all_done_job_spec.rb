# frozen_string_literal: true

require 'rails_helper'

RSpec.describe MarkAllDoneJob, type: :job do
  let(:todo_list) { create(:todo_list) }
  let!(:todo_items) { create_list(:todo_item, 3, todo_list: todo_list, completed: false) }

  before do
    ActiveJob::Base.queue_adapter = :test
  end

  describe 'enqueueing the job' do
    it 'enqueues the job' do
      expect do
        described_class.perform_later(todo_list.id)
      end.to have_enqueued_job(described_class).with(todo_list.id)
    end
  end

  describe '#perform' do
    it 'marks all todo_items as completed' do
      described_class.perform_now(todo_list.id)

      todo_items.each do |item|
        expect(item.reload.completed).to be true
      end
    end

    it 'marks all todo_items as completed and broadcasts to Turbo Streams' do
      # Configuramos un spy en lugar de expect directo
      allow(Turbo::StreamsChannel).to receive(:broadcast_replace_to)

      # Ejecutamos el job
      described_class.perform_now(todo_list.id)

      # Verificamos que se haya llamado
      expect(Turbo::StreamsChannel).to have_received(:broadcast_replace_to).with(
        "todo_list_#{todo_list.id}",
        target: 'todo_items',
        partial: 'todo_items/list',
        locals: { todo_items: todo_list.todo_items }
      )

      # Validamos que los items estén completados
      todo_items.each do |item|
        expect(item.reload.completed).to be true
      end
    end
  end
end
