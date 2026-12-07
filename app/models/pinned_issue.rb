class PinnedIssue < ActiveRecord::Base
  belongs_to :issue
  # empty after the project/user was deleted (on_delete: :nullify)
  belongs_to :project, optional: true
  belongs_to :user, optional: true

  validates :issue_id, presence: true, uniqueness: true
  validates :project_id, presence: true, on: :create
  validates :user_id, presence: true, on: :create

  scope :active, -> { where('expires_at IS NULL OR expires_at > ?', Time.current) }
  scope :expired, -> { where('expires_at IS NOT NULL AND expires_at <= ?', Time.current) }
end
