module Api::V1
  class TodoListsController < ApplicationController
    # GET /api/todolists
    def index
      @todo_lists = TodoList.all

      respond_to :json
    end

    def create
      @todo_list = TodoList.new(todo_list_params)

      if @todo_list.save
        render :show, status: :created
      else
        render json: @todo_list.errors, status: :unprocessable_entity
      end
    end

    def show
      @todo_list = TodoList.find(params[:id])
      respond_to :json
    end

    def destroy
      @todo_list = TodoList.find(params[:id])
      @todo_list.destroy
      head :no_content
    end

    def update
      @todo_list = TodoList.find(params[:id])
      if @todo_list.update(todo_list_params)
        render :show, status: :ok
      else
        render json: @todo_list.errors, status: :unprocessable_entity
      end
    end

    private

    def todo_list_params
      params.require(:todo_list).permit(:name)
    end


  end
end
