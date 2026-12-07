# plugins/redmine_pinned_issues/db/migrate/001_create_pinned_issues.rb

# type: :integer – Redmine's ids are 4-byte integers (MySQL "int"); the
# default bigint makes MySQL refuse the foreign keys ("Referencing column ...
# and referenced column 'id' ... are incompatible") and the plugin migration
# aborts.
# on_delete: deleting an issue removes its pin; deleting a project or user
# keeps the pin (the issue may have been moved; the pin was set by the user).
class CreatePinnedIssues < ActiveRecord::Migration[6.1]
  def change
    create_table :pinned_issues do |t|
      t.references :issue, type: :integer, null: false, index: { unique: true },
                           foreign_key: { on_delete: :cascade }
      t.references :project, type: :integer, null: true, foreign_key: { on_delete: :nullify }
      t.references :user, type: :integer, null: true, foreign_key: { on_delete: :nullify }
      t.datetime :expires_at, null: true
      t.timestamps
    end

    add_index :pinned_issues, :expires_at
  end
end
