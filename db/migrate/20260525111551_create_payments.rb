class CreatePayments < ActiveRecord::Migration[8.1]
  def change
    create_table :payments do |t|
      t.integer :amount
      t.string :currency
      t.string :status

      t.timestamps
    end
  end
end
