module Api::V1
  class TodoItemsController < ApplicationController

    def index
      todo_list = TodoList.find(params[:todo_list_id])
      todo_items = todo_list.todo_items
      render json: todo_items
    end

    def create
      todo_list = TodoList.find(params[:todo_list_id])
      todo_item = todo_list.todo_items.new(todo_item_params)
      if todo_item.save
        render json: todo_item, status: :created
      else
        render json: { errors: todo_item.errors.full_messages }, status: :unprocessable_entity
      end
    end

    def show
      todo_item = TodoItem.find(params[:id])
      render json: todo_item
    end

    def destroy
      todo_item = TodoItem.find(params[:id])
      todo_item.destroy
      head :no_content
    end

    def update
      todo_item = TodoItem.find(params[:id])
      if todo_item.update(todo_item_params)
        render json: todo_item
      else
        render json: { errors: todo_item.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def todo_item_params
      params.require(:todo_item).permit(:description, :completed)
    end
  end
end
