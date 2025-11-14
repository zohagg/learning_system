class Teacher::StudentsController < ApplicationController
  before_action :set_course

  def index
    @students = @course.students
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end
end
