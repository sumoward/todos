class TodosController < ApplicationController
  def index
    @todos = current_user.todos.order(id: :desc)
  end

  def new
    @todo = current_user.todos.build
  end

  def create
    @todo = current_user.todos.build(params.expect(todo: [ :title ]))
    if @todo.save
      redirect_to root_path, status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end
end
