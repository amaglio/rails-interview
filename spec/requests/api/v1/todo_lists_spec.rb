# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "Api::V1::TodoLists", type: :request do
  let!(:todo_lists) { create_list(:todo_list, 3) }
  let(:todo_list) { todo_lists.first }

  describe "GET /api/v1/todo_lists" do
    before { get api_v1_todo_lists_path, headers: json_headers}

    it "returns all todo lists" do
      expect(json.size).to eq(3)
    end

    include_examples "returns status code", 200

    it 'includes todo list records' do

      todo_lists = JSON.parse(response.body)

      aggregate_failures 'includes the id and name' do
        expect(todo_lists.count).to eq(3)
        expect(todo_lists[0].keys).to match_array(['id', 'name'])
        expect(todo_lists[0]['id']).to eq(todo_list.id)
        expect(todo_lists[0]['name']).to eq(todo_list.name)
      end
    end
  end

  describe "GET /api/v1/todo_lists/:id" do
    context "when the record exists" do
      before { get api_v1_todo_list_path(todo_list.id), headers: json_headers }

      it "returns the todo list" do
        expect(json['id']).to eq(todo_list.id)
      end

      include_examples "returns status code", 200
    end

    context "when the record does not exist" do
      before { get api_v1_todo_list_path(9999), headers: json_headers }

      include_examples "returns status code", 404

      it "returns a not found message" do
        expect(json['error']).to match(/not found/i)
      end
    end
  end

  describe "POST /api/v1/todo_lists" do
    let(:valid_attributes) { { todo_list: { name: "New List" } } }

    context "when the request is valid" do
      before { post api_v1_todo_lists_path, params: valid_attributes, headers: json_headers }

      it "creates a todo list" do
        expect(json['name']).to eq("New List")
      end

      include_examples "returns status code", 201
    end

    context "when the request is invalid" do
      before { post api_v1_todo_lists_path, params: { todo_list: { name: "" } }, headers: json_headers }

      include_examples "returns status code", 422

      it "returns a validation failure message" do
        expect(json['errors']['name']).to include("can't be blank")
      end
    end
  end

  describe "PUT /api/v1/todo_lists/:id" do
    let(:valid_attributes) { { todo_list: { name: "Updated List" } } }

    context "when the record exists" do
      before { put api_v1_todo_list_path(todo_list.id), params: valid_attributes, headers: json_headers }

      it "updates the record" do
        expect(json['name']).to eq("Updated List")
      end

      include_examples "returns status code", 200
    end
  end

  describe "DELETE /api/v1/todo_lists/:id" do
    before { delete api_v1_todo_list_path(todo_list.id), headers: json_headers }

    include_examples "returns status code", 204

    it "removes the record from the database" do
      expect(TodoList.exists?(todo_list.id)).to be_falsey
    end
  end
end
