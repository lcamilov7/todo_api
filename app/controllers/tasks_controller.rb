class TasksController < ApplicationController
  before_action :find_task, only: [ :show, :update, :destroy ]
  def show
    render json: @task, status: :ok
  end

  def create
    @task = Task.new(task_params)

    if @task.save
      render json: @task, status: :created
    else
      render json: @task.errors, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      render json: @task, status: :ok
    else
      render json: @task.errors, status: :unprocessable_entity
    end
  end

  def index
    @tasks = Task.all

    render json: @tasks, status: :ok
  end

  def destroy
    if @task.destroy
      head :no_content
    else
      render json: @task, status: :unprocessable_entity
    end
  end

  private

  def find_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :complexity, :urgency, :status)
  end
end
