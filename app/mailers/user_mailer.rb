class UserMailer < ApplicationMailer
  def enrollment_request(course, student, teacher)
    @course = course
    @student = student
    @teacher = teacher
    mail(to: @teacher.email, subject: "New enrollment request")
  end

  def enrollment_approved(course, student, teacher)
    @course = course
    @student = student
    @teacher = teacher
    mail(to: @student.email, subject: "Your enrollment is approved!")
  end


  def test_email
    @user = params[:user]
    mail(to: @user.email, subject: "Test Email")
  end


  def enrollment_rejected(course, student, teacher)
    @course = course
    @student = student
    @teacher = teacher

    mail(to: @student.email, subject: "Your enrollment was rejected")
  end


end
