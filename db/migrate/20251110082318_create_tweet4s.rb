class CreateTweet4s < ActiveRecord::Migration[7.2]
  def change
    create_table :tweet4s do |t|
      t.string :name
      t.text :explain
      t.text :example

      t.timestamps
    end
  end
end
