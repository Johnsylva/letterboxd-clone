class CreateMovies < ActiveRecord::Migration[8.1]
  def change
    create_table :movies do |t|
      t.string :title
      t.string :release_year
      t.string :description
      t.string :poster_url

      t.timestamps
    end
  end
end
