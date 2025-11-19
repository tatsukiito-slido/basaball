class CreateTweet3s < ActiveRecord::Migration[7.2]
  def change
    create_table :tweet3s do |t|
      t.string :title
      t.text :content

      t.timestamps
    end
  end
end
