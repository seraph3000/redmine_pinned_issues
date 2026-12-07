class PinnedJournal < ActiveRecord::Base
  belongs_to :journal
  belongs_to :issue
  # empty after the project/user was deleted (on_delete: :nullify)
  belongs_to :project, optional: true
  belongs_to :user, optional: true

  validates :journal_id, presence: true, uniqueness: true
  validates :issue_id,   presence: true
  validates :project_id, presence: true, on: :create
  validates :user_id,    presence: true, on: :create
end