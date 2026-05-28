class CreateCells < ActiveRecord::Migration[8.1]
  def change
    create_table :cells do |t|
      t.integer :row
      t.string :column
      t.integer :status
      t.boolean :notified

      t.timestamps
    end
  end
end
