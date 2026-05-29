require 'rails_helper'

RSpec.describe "Payments", type: :request do
  let(:merchant) { create(:merchant) }
  let(:payment) { create(:payment, merchant: merchant) }

  describe "GET /payments" do
    it "returns all payments" do
      payment
      get "/payments", headers: { "Authorization" => "Bearer secret123" }
      expect(response).to have_http_status(:ok)
    end

    it "returns unauthorized without token" do
      get "/payments"
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "POST /payments" do
    it "creates a payment" do
      post "/payments",
           params: { payment: { amount: 100, currency: "SGD", status: "pending", merchant_id: merchant.id } },
           headers: { "Authorization" => "Bearer secret123" }
      expect(response).to have_http_status(:created)
    end

    it "returns error with invalid params" do
      post "/payments",
           params: { payment: { amount: -1, currency: "SGD", status: "pending", merchant_id: merchant.id } },
           headers: { "Authorization" => "Bearer secret123" }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "PATCH /payments/:id" do
    it "updates a payment" do
      patch "/payments/#{payment.id}",
            params: { payment: { status: "succeeded" } },
            headers: { "Authorization" => "Bearer secret123" }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["status"]).to eq("succeeded")
    end
  end

  describe "DELETE /payments/:id" do
    it "deletes a payment" do
      delete "/payments/#{payment.id}",
             headers: { "Authorization" => "Bearer secret123" }
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /payments/:id" do
    it "returns 404 for non-existent payment" do
      get "/payments/999",
          headers: { "Authorization" => "Bearer secret123" }
      expect(response).to have_http_status(:not_found)
    end
  end
end
