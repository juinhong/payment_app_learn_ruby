class CreateIdempotencyKeys < ActiveRecord::Migration[8.1]
  def change
    create_table :idempotency_keys do |t|
      t.string :key
      t.text :response
      t.integer :status_code

      t.timestamps
    end
  end
end
