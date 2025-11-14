class Recruiters::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_recruiter

  before_action :set_user, only: [:show, :edit, :update, :destroy]


  def index
    @users = User.all
  end

  def new
    @user = User.new
  end

  def create
  @user = User.new(user_params)
  if @user.save
    redirect_to recruiters_users_path, notice: "User created successfully"
  else
    render :new
  end
end
  def show
    # @user is already set by before_action
  end

    def edit
    end

    def update
      if @user.update(user_params)
        redirect_to recruiters_users_path, notice: "User updated successfully."
      else
        render :edit
      end
    end

   def destroy
  @user.destroy
  redirect_to recruiters_users_path, notice: "User deleted successfully."
end


  private

 # app/controllers/recruiters/users_controller.rb
def user_params
  params.require(:user).permit(:name, :email, :role, :roll_no, :date_of_admission, :department, :password, :password_confirmation)
end

 def set_user
      @user = User.find(params[:id])
    end




  def ensure_recruiter
    redirect_to root_path, alert: "Access denied" unless current_user.recruiter?
  end
end
