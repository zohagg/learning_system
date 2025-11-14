class Teacher::EnrollmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_teacher

  def index
    @pending_enrollments = Enrollment.joins(:course)
                                     .where(courses: { teacher_id: current_user.id }, status: "pending")
  end

def create
  @course = Course.find(params[:course_id])
  @enrollment = Enrollment.new(course: @course, student: current_user, status: "pending")

   if @enrollment.save
      # ✅ Send email to teacher when a student requests enrollment
      UserMailer.enrollment_request(@course, current_user, @course.teacher).deliver_now
    redirect_to my_courses_path, notice: "Enrollment request sent! Waiting for approval."
  else
    redirect_to courses_path, alert: "Unable to send request."
  end
end


# Corrected approve method
def approve
  @enrollment = Enrollment.find(params[:id])
  @enrollment.update(status: Enrollment::STATUS_APPROVED)

EnrollmentMailer.with(student: @enrollment.student, course: @enrollment.course)
                .enrollment_approved
                .deliver_later


  redirect_to pending_enrollments_teacher_enrollments_path, notice: "Enrollment approved and student notified!"
end


def reject
  @enrollment = Enrollment.find(params[:id])
  @enrollment.update(status: Enrollment::STATUS_REJECTED)

  # Send email to student
  UserMailer.enrollment_rejected(@enrollment.course, @enrollment.student, current_user).deliver_later

  redirect_to pending_enrollments_teacher_enrollments_path, alert: "Enrollment rejected."
end



 def pending_enrollments
  @pending_enrollments = Enrollment.joins(:course)
                                   .where(courses: { teacher_id: current_user.id }, status: Enrollment::STATUS_PENDING)
                                   .includes(:student, :course)

end


  private

  def ensure_teacher
    redirect_to root_path, alert: "Access denied" unless current_user.teacher?
  end
end
