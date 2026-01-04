class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_project

  def create
    @task = @project.tasks.build(task_params)
    if @task.save
      redirect_to @project, notice: "Task added"
    else
      redirect_to @project, alert: "Task could not be added"
    end
  end

  def update
    @task = @project.tasks.find(params[:id])
    @task.update(done: !@task.done)
    redirect_to @project
  end

  def destroy
    @task = @project.tasks.find(params[:id])
    @task.destroy
    redirect_to @project, notice: "Task deleted"
  end

  private

  def set_project
    @project = current_user.projects.find(params[:project_id])
  end

  def task_params
    params.require(:task).permit(:title, :due_date)
  end
end
