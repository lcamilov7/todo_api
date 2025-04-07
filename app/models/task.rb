class Task < ApplicationRecord
  validates :title, length: { minimum: 3, maximum: 20 }
  validates :description, length: { minimum: 10, maximum: 200 }
  validates :complexity, numericality: { only_integer: true, in: 0..10 }
  validates :urgency, numericality: { only_integer: true, in: 0..10 }
  validates :title, :description, :complexity, :urgency, presence: true

  before_save :calculate_priotity

  private

  def calculate_priotity
    self.priority = ((complexity + urgency) / 2)
  end
end
