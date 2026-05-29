require 'rails_helper'

RSpec.describe "Webhooks", type: :request do
  let(:merchant) { create(:merchant) }
  let(:payment) { create(:payment, merchant: merchant) }

  describe "POST /webhooks" do
    it "handles payment.succeeded event" do
      post "/webhooks",
           params: { type: "payment.succeeded", data: { payment_id: payment.id } }.to_json,
           headers: { "Content-Type" => "application/json" }
      expect(response).to have_http_status(:ok)
      expect(payment.reload.status).to eq("succeeded")
    end

    it "handles payment.failed event" do
      post "/webhooks",
           params: { type: "payment.failed", data: { payment_id: payment.id } }.to_json,
           headers: { "Content-Type" => "application/json" }
      expect(response).to have_http_status(:ok)
      expect(payment.reload.status).to eq("failed")
    end

    it "handles unknown event" do
      post "/webhooks",
           params: { type: "unknown.event", data: {} }.to_json,
           headers: { "Content-Type" => "application/json" }
      expect(response).to have_http_status(:ok)
    end
  end
end
