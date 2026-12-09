Rails.application.routes.draw do
  root "job#index"

  resources :jobs, controller: "job"

  post "/mark-complete/:id", to: "job#complete_job", as: :mark_complete
end
