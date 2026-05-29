FactoryBot.define do
  factory :payment do
    amount { 100 }
    currency { "SGD" }
    status { "pending" }
    association :merchant
  end

  factory :merchant do
    name { "Test Merchant" }
    email { "test@merchant.com" }
  end
end
