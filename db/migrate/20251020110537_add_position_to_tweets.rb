class AddPositionToTweets < ActiveRecord::Migration[7.2]
  def change
    add_column :tweets, :position, :string
  end
end
