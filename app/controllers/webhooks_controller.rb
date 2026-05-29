class WebhooksController < ApplicationController
  def receive
    payload = JSON.parse(request.body.read)
    event_type = payload["type"]

    case event_type
    when "payment.succeeded"
      handle_payment_succeeded(payload["data"])
    when "payment.failed"
      handle_payment_failed(payload["data"])
    else
      Rails.logger.info "Unhandled webhook: #{event_type}"
    end

    render json: { received: true }
  end

  private

  def handle_payment_succeeded(data)
    payment = Payment.find_by(id: data["payment_id"])
    payment&.update(status: "succeeded")
  end

  def handle_payment_failed(data)
    payment = Payment.find_by(id: data["payment_id"])
    payment&.update(status: "failed")
  end
end
