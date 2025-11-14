# app/models/submission.rb
class Submission < ApplicationRecord
  belongs_to :assignment
  belongs_to :student, class_name: "User"

  has_many_attached :files

  validates :files, presence: true

  before_create :set_submitted_at

  def graded?
    grade.present?
  end

  private

  def set_submitted_at
    self.submitted_at ||= Time.current
  end
end
