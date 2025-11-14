class Teacher::NotesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_teacher
  before_action :set_course
  before_action :set_note, only: [:show, :edit, :update, :destroy]
  

  def index
    @notes = @course.notes
  end

  def new
    @note = @course.notes.build
  end

  def create
    @note = @course.notes.build(note_params)
    if @note.save
      redirect_to teacher_course_path(@course), notice: "Note created successfully."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @note.update(note_params)
      redirect_to teacher_course_path(@course), notice: "Note updated successfully."
    else
      render :edit
    end
  end

def destroy
  @note.destroy

  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to teacher_course_path(@course), notice: "Note deleted successfully." }
  end
end



  private

  def set_course
    @course = current_user.courses.find(params[:course_id])
  end

  def set_note
    @note = @course.notes.find(params[:id])
  end

 def note_params
  params.require(:note).permit(:title, :content, attachments: [])
end


  def ensure_teacher
    redirect_to root_path, alert: "Access denied" unless current_user.teacher?
  end
end
