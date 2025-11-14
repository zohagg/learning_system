class Students::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_student

   def index
    # Only show courses that have been approved
    @my_courses = current_user.enrollments.where(status: Enrollment::STATUS_APPROVED).map(&:course)

    # Show pending courses separately
    @pending_courses = current_user.enrollments.where(status: Enrollment::STATUS_PENDING).map(&:course)
  end


  private

  def ensure_student
    redirect_to root_path, alert: "Access denied" unless current_user.student?
  end
end
