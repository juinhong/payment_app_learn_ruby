FactoryBot.define do
  factory :idempotency_key do
    key { "MyString" }
    response { "MyText" }
    status_code { 1 }
  end
end
