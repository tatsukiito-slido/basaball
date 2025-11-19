class AddColumnsToTweet3s < ActiveRecord::Migration[7.2]
  def change
    add_column :tweet3s, :name, :string
    add_column :tweet3s, :explain, :text
    add_column :tweet3s, :example, :text
  end
end
