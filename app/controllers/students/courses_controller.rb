class Students::CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_student

 def index
    # Courses student is NOT enrolled in (approved or pending)
    @courses = Course.where.not(
      id: current_user.enrollments.select(:course_id)
    )
  end


  def show
    @course = Course.find(params[:id])

    unless current_user.enrolled_courses.include?(@course)
      redirect_to students_my_courses_path, alert: "You are not enrolled in this course"
      return
    end

    @assignments = @course.assignments
    @notes = @course.notes
  end
  

  def my_courses
    # Only show courses that have been approved
    @my_courses = current_user.enrollments.where(status: Enrollment::STATUS_APPROVED).map(&:course)

    # Show pending courses separately
    @pending_courses = current_user.enrollments.where(status: Enrollment::STATUS_PENDING).map(&:course)
  end

 


  def register
    @course = Course.find(params[:id])
    
    # Create enrollment with PENDING status
    Enrollment.create!(
      student: current_user,
      course: @course,
      status: Enrollment::STATUS_PENDING
    )

    redirect_to students_courses_path, notice: "Registration request sent to the teacher!"
  end


  private

  def ensure_student
    redirect_to root_path, alert: "Access denied" unless current_user.student?
  end
end