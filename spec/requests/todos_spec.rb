require "rails_helper"

RSpec.describe "Todo ownership", type: :request do
  let(:user) { User.create!(email: "person@example.com", password: Features::PASSWORD) }
  let(:other_user) { User.create!(email: "other@example.com", password: Features::PASSWORD) }
  let(:other_todo) { other_user.todos.create!(title: "Buy milk") }

  def sign_in_user
    post session_path, params: { session: { email: user.email, password: Features::PASSWORD } }
    expect(response).to redirect_to(root_path)
  end

  it "requires authentication before changing completion" do
    post todo_completion_path(other_todo)
    expect(response).to redirect_to(new_session_path)
    expect(other_todo.reload).not_to be_completed
  end

  it "rejects attempts to complete or reopen another account's todo" do
    sign_in_user

    post todo_completion_path(other_todo)
    expect(response).to have_http_status(:not_found)
    expect(other_todo.reload).not_to be_completed

    other_todo.complete!
    delete todo_completion_path(other_todo)
    expect(response).to have_http_status(:not_found)
    expect(other_todo.reload).to be_completed
  end

  it "ignores submitted ownership and completion metadata when creating a todo" do
    sign_in_user
    post todos_path, params: { todo: {
      title: "  Buy milk  ", user_id: other_user.id, completed_at: Time.current
    } }

    expect(response).to redirect_to(root_path)
    todo = user.todos.sole
    expect(todo.title).to eq("Buy milk")
    expect(todo).not_to be_completed
    expect(other_user.todos).to be_empty
  end

  it "shows a validation error and does not persist a blank title" do
    sign_in_user
    expect {
      post todos_path, params: { todo: { title: "   " } }
    }.not_to change(Todo, :count)
    expect(response).to have_http_status(422)
    expect(Nokogiri::HTML(response.body).text).to include("Title can't be blank")
  end

  it "does not grant access to legacy rows when someone registers the same email" do
    user_email = "legacy@example.com"
    legacy = Todo.insert!({ title: "Legacy todo", email: user_email }, returning: [ :id ])
    post registration_path, params: { user: { email: user_email, password: Features::PASSWORD } }
    expect(response).to redirect_to(root_path)

    get root_path
    expect(response.body).not_to include("Legacy todo")

    post todo_completion_path(legacy.rows.sole.sole)
    expect(response).to have_http_status(:not_found)
  end
end
