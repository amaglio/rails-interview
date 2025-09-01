# frozen_string_literal: true
class TodoItemsController < ApplicationController
  before_action :set_todo_list
  before_action :set_todo_item, only: [:show, :edit, :update, :destroy]

  # GET /todolists/:todo_list_id/todo_items
  def index
    @todo_items = @todo_list.todo_items

    respond_to :html
  end

  # GET /todolists/:todo_list_id/todo_items/:id
  def show
  end

  # GET /todolists/:todo_list_id/todo_items/new
  def new
    @todo_item = @todo_list.todo_items.new
  end

  # GET /todolists/:todo_list_id/todo_items/:id/edit
  def edit
  end

  # POST /todolists/:todo_list_id/todo_items
  def create
    @todo_item = @todo_list.todo_items.new(todo_item_params)

    if @todo_item.save
      redirect_to todo_list_path(@todo_list), notice: "Todo item was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /todolists/:todo_list_id/todo_items/:id
  def update
    @todo_item = @todo_list.todo_items.find(params[:id])

    if @todo_item.update(todo_item_params)
      redirect_to todo_list_path(@todo_list), notice: "Todo item was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /todolists/:todo_list_id/todo_items/:id
  def destroy
    @todo_item.destroy
    redirect_to todo_list_path(@todo_list), notice: "Todo item was successfully deleted."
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
