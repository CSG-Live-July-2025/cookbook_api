class CreateRecipes < ActiveRecord::Migration[8.0]
  def change
    create_table :recipes do |t|
      t.string :chef
      t.string :instruction
      t.string :ingredients
      t.integer :cook_time

      t.timestamps
    end
  end
end
