class Students::AssignmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_student
  before_action :set_course, only: [ :show]
  before_action :set_assignment, only: [:show]


  def index
    # Courses the student is enrolled in
    @courses = current_user.enrollments.where(status: Enrollment::STATUS_APPROVED).map(&:course)

    # All assignments from those courses
    @assignments = Assignment.where(course: @courses).order(:due_date)

    # Student submissions
    @submissions = Submission.where(student: current_user, assignment_id: @assignments.pluck(:id))
  end








  
    # show single assignment + submission form
  def show
    @submission = current_user.submissions.find_by(assignment: @assignment) ||
                  @assignment.submissions.build(student: current_user)
  end

  private

  def ensure_student
    redirect_to root_path, alert: "Access denied" unless current_user.student?
  end

  # load course for routes like /students/courses/:course_id/assignments/:id
  def set_course
    @course = Course.find(params[:course_id])
  end

  # load assignment from course
  def set_assignment
    @assignment = @course.assignments.find(params[:id])
  end
end

