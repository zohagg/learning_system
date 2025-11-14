Rails.application.routes.draw do
  # Devise routes
  devise_scope :user do
    root to: "devise/sessions#new"
  end

  devise_for :users, controllers: { registrations: 'users/registrations' }

  devise_scope :user do
    get 'students/edit_profile', to: 'devise/registrations#edit', as: :edit_student_profile
    put 'students/update_profile', to: 'devise/registrations#update', as: :student_profile
  end

  # Teacher namespace
  namespace :teacher do
    get 'dashboard', to: 'dashboards#teacher'
    get 'pending_enrollments', to: 'enrollments#pending_enrollments', as: :pending_enrollments

    resources :courses do
      resources :students, only: [:index]
      resources :assignments do
        resources :submissions, only: [:index, :show, :edit, :update, :destroy]
      end
      resources :notes
    end

    resources :enrollments, only: [:create, :index] do
      member do
        patch :approve
        delete :reject
      end
      collection do
        get :pending_enrollments
      end
    end
  end

  # Students namespace
 # Students namespace
  namespace :students do
    get 'dashboard', to: 'dashboard#index', as: 'dashboard'
    get 'assignments', to: 'assignments#index', as: 'assignments'

    resources :courses, only: [:index, :show] do
      member do
        post :register
      end
      collection do
        get :my_courses
      end

      resources :assignments, only: [:index,:show] do
        resources :submissions, only: [ :create, :show ]
        
      end
    end
  end
  

  # Recruiters namespace
  namespace :recruiters do
     resources :courses, only: [:show]
    get "dashboard", to: "dashboard#index"
    resources :users, only: [:index, :new, :create, :show, :edit, :update, :destroy]
  end
end
