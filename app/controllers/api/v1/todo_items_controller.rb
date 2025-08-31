module Api
  module V1
    class TodoItemsController < BaseController
      before_action :set_todo_list
      before_action :set_todo_item, only: [:show, :update, :destroy]

      # GET /api/v1/todo_lists/:todo_list_id/todo_items
      def index
        render json: @todo_list.todo_items
      end

      # GET /api/v1/todo_lists/:todo_list_id/todo_items/:id
      def show
        render json: @todo_item
      end

      # POST /api/v1/todo_lists/:todo_list_id/todo_items
      def create
        item = @todo_list.todo_items.create!(todo_item_params)
        render json: item, status: :created
      end

      # PUT /api/v1/todo_lists/:todo_list_id/todo_items/:id
      def update
        @todo_item.update!(todo_item_params)
        render json: @todo_item
      end

      # DELETE /api/v1/todo_lists/:todo_list_id/todo_items/:id
      def destroy
        @todo_item.destroy
        head :no_content
      end

      private

      def set_todo_list
        @todo_list = TodoList.find(params[:todo_list_id])
      end

      def set_todo_item
        @todo_item = @todo_list.todo_items.find(params[:id])
      end

      def todo_item_params
        params.require(:todo_item).permit(:description, :completed)
      end
    end
  end
end
