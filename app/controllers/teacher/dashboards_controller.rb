# app/controllers/teacher/dashboards_controller.rb
module Teacher
  class DashboardsController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_teacher!

    def teacher
      @courses = current_user.courses
    end

    private

    def ensure_teacher!
      redirect_to root_path, alert: "Access denied!" unless current_user&.teacher?
    end
  end
end
