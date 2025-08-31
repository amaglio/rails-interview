# frozen_string_literal: true

module Api
  module V1
    class TodoListsController < BaseController

      before_action :set_todo_list, only: [:show, :update, :destroy]

      # GET /api/v1/todo_lists
      def index
        @todo_lists = TodoList.all # TODO: add pagination Kamikari
      end

      # POST /api/v1/todo_lists
      def create
        @todo_list = TodoList.create!(todo_list_params)
        render :create, status: :created
      end

      # GET /api/v1/todo_lists/:id
      def show
      end

      # PUT /api/v1/todo_lists/:id
      def update
        @todo_list.update!(todo_list_params)
        render :update
      end

      # DELETE /api/v1/todo_lists/:id
      def destroy
        @todo_list.destroy
        head :no_content
      end

      private

      def set_todo_list
        @todo_list = TodoList.find(params[:id])
      end

      def todo_list_params
        params.require(:todo_list).permit(:name)
      end
    end
  end
end
