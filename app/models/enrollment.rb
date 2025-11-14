class Enrollment < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :course

 belongs_to :student, class_name: "User"

  # Status constants
  STATUS_PENDING  = 0
  STATUS_APPROVED = 1
  STATUS_REJECTED = 2

  # Helper methods
  def pending?
    status == STATUS_PENDING
  end

  def approved?
    status == STATUS_APPROVED
  end

  def rejected?
    status == STATUS_REJECTED
  end

  # Optional: set status by name
  def mark_approved!
    update(status: STATUS_APPROVED)
  end

  def mark_rejected!
    update(status: STATUS_REJECTED)
  end
end
