class CreatePrices < ActiveRecord::Migration[7.1]
  def change
    create_table :prices do |t|
      t.string :symbol
      t.decimal :value

      t.timestamps
    end
  end
end
