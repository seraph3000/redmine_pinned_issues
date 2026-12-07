# Installations migrated before 001/002 got their on_delete rules (e.g. on
# PostgreSQL, where the bigint columns worked): deleting a user who pinned an
# issue or note, or a project an issue was moved out of, failed on the
# foreign keys. Bring the keys and NULL rules in line with 001/002; does
# nothing where they already match.
class FixPinnedForeignKeysOnDelete < ActiveRecord::Migration[6.1]
  RULES = {
    pinned_issues:   { issues: :cascade, projects: :nullify, users: :nullify },
    pinned_journals: { journals: :cascade, issues: :cascade, projects: :nullify, users: :nullify }
  }.freeze

  def up
    RULES.each do |table, refs|
      next unless table_exists?(table)

      refs.each do |to_table, on_delete|
        column = "#{to_table.to_s.singularize}_id"
        change_column_null table, column, true if on_delete == :nullify && !column_null?(table, column)

        fk = foreign_keys(table).find { |k| k.to_table.to_s == to_table.to_s && k.column == column }
        next if fk && fk.on_delete == on_delete

        remove_foreign_key table, name: fk.name if fk
        add_foreign_key table, to_table, column: column, on_delete: on_delete
      end
    end
  end

  def down
    # nothing to undo: the stricter keys only made deletions fail
  end

  private

  def column_null?(table, column)
    columns(table).find { |c| c.name == column }&.null
  end
end
