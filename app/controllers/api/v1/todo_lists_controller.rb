# frozen_string_literal: true

module Api
  module V1
    class TodoListsController < BaseController
      include ErrorHandler
      before_action :set_todo_list, only: [:show, :update, :destroy]

      def index
        #todo: pagination
        @todo_lists = TodoList.all
      end

      def create
        @todo_list = TodoList.new(todo_list_params)

        if @todo_list.save
          render :show, status: :created
        else
          render_validation_errors(@todo_list)
        end
      end

      def show
      end

      def update
        if @todo_list.update(todo_list_params)
          render :show
        else
          render_validation_errors(@todo_list)
        end
      end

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
