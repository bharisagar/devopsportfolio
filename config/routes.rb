Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }
  
  root 'home#index'
  
  get 'admin/dashboard', to: 'admin#dashboard'
  get 'admin/students/:id/assignments', to: 'admin#student_assignments', as: 'admin_student_assignments'
  
  get 'assignments', to: 'assignments#index', as: 'student_assignments'
  resources :assignments, except: [:index]
end