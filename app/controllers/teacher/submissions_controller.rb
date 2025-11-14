module Teacher
  class SubmissionsController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_teacher
    before_action :set_course
    before_action :set_assignment
    before_action :set_submission, only: [:show, :edit, :update]

    def index
      @submissions = @assignment.submissions.includes(:student)
    end

    def show; end

    def edit; end

    def update
      if @submission.update(submission_params)
        redirect_to teacher_course_assignment_path(@course, @assignment), notice: "Grade saved successfully."
      else
        flash.now[:alert] = @submission.errors.full_messages.to_sentence
        render :edit
      end
    end

    private

    def set_course
      @course = Course.find(params[:course_id])
    end

    def set_assignment
      @assignment = @course.assignments.find(params[:assignment_id])
    end

    def set_submission
      @submission = @assignment.submissions.find(params[:id])
    end

    def submission_params
      params.require(:submission).permit(:grade)
    end

    def ensure_teacher
      redirect_to root_path, alert: "Access denied" unless current_user.teacher?
    end
  end
end
