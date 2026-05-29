FactoryBot.define do
  factory :refund do
    payment { nil }
    amount { 1 }
    status { "MyString" }
  end
end
