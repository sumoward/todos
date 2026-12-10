class Todo < ApplicationRecord
  belongs_to :user
  normalizes :title, with: ->(title) { title.strip }
  validates :title, presence: true, length: { maximum: 255 }

  def completed?
    completed_at?
  end

  def complete!
    touch :completed_at
  end

  def mark_incomplete!
    update_column(:completed_at, nil, touch: true)
  end
end
