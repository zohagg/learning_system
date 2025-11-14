module Recruiters
  class CoursesController < ApplicationController
    before_action :authenticate_user!  # Ensure recruiter is logged in
    before_action :set_course

    def show
      @assignments = @course.assignments
      @notes = @course.notes
    end

    private

    def set_course
      @course = Course.find(params[:id])
    end
  end
end
