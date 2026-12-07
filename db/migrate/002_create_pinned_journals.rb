# type: :integer and on_delete: see 001_create_pinned_issues.rb
class CreatePinnedJournals < ActiveRecord::Migration[6.1]
  def change
    create_table :pinned_journals do |t|
      t.references :journal, type: :integer, null: false, index: { unique: true },
                             foreign_key: { on_delete: :cascade }
      t.references :issue,   type: :integer, null: false, foreign_key: { on_delete: :cascade }
      t.references :project, type: :integer, null: true,  foreign_key: { on_delete: :nullify }
      t.references :user,    type: :integer, null: true,  foreign_key: { on_delete: :nullify }
      t.timestamps
    end
  end
end
