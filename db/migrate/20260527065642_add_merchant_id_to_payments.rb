class AddMerchantIdToPayments < ActiveRecord::Migration[8.1]
  def change
    add_reference :payments, :merchant, null: true, foreign_key: true
  end
end
