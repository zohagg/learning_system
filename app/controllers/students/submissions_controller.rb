class Students::SubmissionsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_student
  before_action :set_course
  before_action :set_assignment





def show
  @course = Course.find(params[:course_id])
  @assignment = @course.assignments.find(params[:assignment_id])
  @submission = @assignment.submissions.find(params[:id])
end


  def create
    # ensure student is enrolled (and approved)
    unless current_user.enrolled_courses.include?(@course)
      redirect_to students_courses_path, alert: "You are not enrolled in this course" and return
    end

    # check assignment open
    unless @assignment.open_for_submission?
      redirect_to students_course_path(@course), alert: "Assignment is closed. You cannot submit." and return
    end

    # prevent duplicate submission? You may want to allow multiple and keep latest — here we create a new submission
    @submission = @assignment.submissions.build(student: current_user, submitted_at: Time.current)

    if params[:submission] && params[:submission][:files].present?
      @submission.files.attach(params[:submission][:files])
    end

    if @submission.save
      redirect_to students_course_path(@course), notice: "Submission uploaded successfully."
    else
      redirect_to students_course_path(@course), alert: @submission.errors.full_messages.to_sentence
    end
  end

  private

  def ensure_student
    redirect_to root_path, alert: "Access denied" unless current_user.student?
  end

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_assignment
    @assignment = @course.assignments.find(params[:assignment_id])
  end
end
