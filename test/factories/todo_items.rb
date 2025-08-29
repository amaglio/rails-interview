FactoryBot.define do
  factory :todo_item do
    description { "MyText" }
    status { false }
    todo_list { nil }
  end
end
