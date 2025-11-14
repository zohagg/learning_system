class Assignment < ApplicationRecord
  belongs_to :course
  has_many_attached :files
  has_many :submissions, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true


  def open_for_submission?
    return true if due_date.nil? # no due date → always open
    Time.current <= due_date
  end
  
end
