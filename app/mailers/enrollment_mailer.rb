# app/mailers/enrollment_mailer.rb
class EnrollmentMailer < ApplicationMailer
  def enrollment_approved
    @student = params[:student]
    @course = params[:course]

    mail(to: @student.email, subject: "Your enrollment has been approved!")
  end
end
