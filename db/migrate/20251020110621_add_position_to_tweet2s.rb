class AddPositionToTweet2s < ActiveRecord::Migration[7.2]
  def change
    add_column :tweet2s, :position, :string
  end
end
