class RemoveIdempotencyKeyFromPayments < ActiveRecord::Migration[8.1]
  def change
    remove_column :payments, :idempotency_key, :string
  end
end
