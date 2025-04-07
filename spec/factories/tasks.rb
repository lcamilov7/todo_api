FactoryBot.define do
  factory :task do
    title { 'Task 1' }
    description { 'This a description for the created task' }
    urgency { 5 }
    complexity { 8 }
  end

  trait :aux do
    title { 'Task 2' }
    description { 'This a description for the created task' }
    urgency { 8 }
    complexity { 9 }
  end
end
