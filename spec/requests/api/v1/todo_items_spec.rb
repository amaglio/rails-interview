# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Api::V1::TodoItems', type: :request do
  let(:todo_list) { create(:todo_list) }
  let!(:todo_items) { create_list(:todo_item, 3, todo_list: todo_list) }
  let(:todo_item_id) { todo_items.first.id }

  describe 'GET /index' do
    before { get api_v1_todo_list_todo_items_path(todo_list), headers: json_headers }

    it 'returns todo items' do
      expect(json.size).to eq(3)
    end

    include_examples 'returns status code', 200
  end

  describe 'POST /create' do
    let(:valid_attributes) { { todo_item: { description: 'New Task', completed: false } } }

    context 'when request is valid' do
      before { post api_v1_todo_list_todo_items_path(todo_list), params: valid_attributes, headers: json_headers }

      it 'creates a todo item' do
        expect(json['description']).to eq('New Task')
      end

      include_examples 'returns status code', 201
    end

    context 'when request is invalid' do
      before do
        post api_v1_todo_list_todo_items_path(todo_list), params: { todo_item: { description: nil } },
                                                          headers: json_headers
      end

      it 'returns validation errors' do
        expect(json['errors']['description']).to include("can't be blank")
      end

      include_examples 'returns status code', 422
    end
  end

  describe 'PUT /update' do
    let(:valid_attributes) { { todo_item: { description: 'Updated Task' } } }

    context 'when the record exists' do
      before do
        put api_v1_todo_list_todo_item_path(todo_list, todo_item_id), params: valid_attributes, headers: json_headers
      end

      it 'updates the record' do
        expect(json['description']).to eq('Updated Task')
      end

      include_examples 'returns status code', 200
    end
  end

  describe 'DELETE /destroy' do
    before { delete api_v1_todo_list_todo_item_path(todo_list, todo_item_id), headers: json_headers }

    include_examples 'returns status code', 204
  end
end
