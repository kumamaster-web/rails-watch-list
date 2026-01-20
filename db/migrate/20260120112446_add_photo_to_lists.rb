class AddPhotoToLists < ActiveRecord::Migration[7.1]
  def change
    add_column :lists, :photo, :string, default: "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=800"
  end
end
