require 'rails_helper'

RSpec.describe Payment, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      merchant = Merchant.create(name: "Shopee", email: "shopee@example.com")
      payment = Payment.new(amount: 100, currency: "SGD", status: "pending", merchant: merchant)
      expect(payment).to be_valid
    end

    it 'is invalid without amount' do
      payment = Payment.new(currency: "SGD", status: "pending")
      expect(payment).not_to be_valid
    end

    it 'is invalid with negative amount' do
      payment = Payment.new(amount: -1, currency: "SGD", status: "pending")
      expect(payment).not_to be_valid
    end

    it 'is invalid with invalid status' do
      payment = Payment.new(amount: 100, currency: "SGD", status: "invalid")
      expect(payment).not_to be_valid
    end
  end
end
