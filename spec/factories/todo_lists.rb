# frozen_string_literal: true

FactoryBot.define do
  factory :todo_list do
    sequence(:name) { |n| "Todo List #{n}" }

    trait :with_items do
      transient do
        items_count { 5 } # item by default
      end

      after(:create) do |todo_list, evaluator|
        create_list(:todo_item, evaluator.items_count, todo_list: todo_list)
      end
    end
  end
end