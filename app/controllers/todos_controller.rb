class TodosController < ApplicationController
  before_action :authenticate_user!
  before_action :set_todo, only: [:show, :update, :destroy]

  def index
    page = params[:page]&.to_i || 1
    limit = params[:limit]&.to_i || 1

    limit = 10 if limit <= 0 || limit > 100

    todos = current_user.todos.offset((page - 1) * limit).limit(limit)

    total = current_user.todos.count

    render json: {
      data: todos,
      page: page,
      limit: limit,
      total: total
    }
  end

  def create
    @todo = current_user.todos.build(todo_params)

    if @todo.save
      render json: @todo, status: :created
    else
      render json: { errors: @todo.errors.full_message }, status: :unprocessable_entity
    end
  end

  def show
    render json: @todo
  end

  def update
    if @todo.update(todo_params)
      render json: @todo
    else
      render json: { errors: @todo.errors.full_message }, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    render json: { message: "Todo deleted successfully" }, status: :ok
  end

  private

  def set_todo
    @todo = current_user.todos.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Todo not found' }, status: 404
  end

  def todo_params
    params.require(:todo).permit(:title, :description, :completed)
  end
end
