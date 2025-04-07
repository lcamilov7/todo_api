class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.boolean :status, default: false
      t.integer :priority
      t.integer :urgency, null: false
      t.integer :complexity, null: false

      t.timestamps
    end
  end
end
