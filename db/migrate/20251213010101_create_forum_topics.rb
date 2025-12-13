class CreateForumTopics < ActiveRecord::Migration[8.0]
  def change
    create_table :forum_topics do |t|
      t.string :title, null: false
      t.references :user, foreign_key: true, null: false
      t.integer :posts_count, null: false, default: 0
      t.timestamps
    end
    add_index :forum_topics, :updated_at
  end
end
