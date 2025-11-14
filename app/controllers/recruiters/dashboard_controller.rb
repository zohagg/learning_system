class Recruiters::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_recruiter

  def index
    @courses = Course.all.includes(:assignments, :notes)
  end

  private

  def ensure_recruiter
    redirect_to root_path, alert: "Access denied" unless current_user.recruiter?
  end
end
