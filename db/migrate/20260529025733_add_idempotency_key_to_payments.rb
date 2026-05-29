class AddIdempotencyKeyToPayments < ActiveRecord::Migration[8.1]
  def change
    add_column :payments, :idempotency_key, :string
  end
end
