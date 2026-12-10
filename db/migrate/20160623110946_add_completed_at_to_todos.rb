class AddCompletedAtToTodos < ActiveRecord::Migration[4.2]
  def change
    add_column :todos, :completed_at, :datetime
  end
end
