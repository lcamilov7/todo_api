require 'rails_helper'

RSpec.describe Task, type: :model do
  context 'validations' do
    it { validate_presence_of(:title) }
    it { validate_presence_of(:description) }
    it { validate_presence_of(:status) }
    it { validate_presence_of(:urgency) }
    it { validate_presence_of(:complexity) }
    it { validate_inclusion_of(:urgency) .in_range(1..10) }
    it { validate_inclusion_of(:complexity) .in_range(1..10) }
  end
end
