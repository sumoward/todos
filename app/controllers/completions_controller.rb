class CompletionsController < ApplicationController
  def create
    todo.complete!
    redirect_to root_path, status: :see_other
  end

  def destroy
    todo.mark_incomplete!
    redirect_to root_path, status: :see_other
  end

  private

  def todo
    current_user.todos.find(params[:todo_id])
  end
end
