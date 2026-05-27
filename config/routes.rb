Rails.application.routes.draw do
  root "home#index"

  get "/manage-players", to: "players#index", as: :manage_players
  resources :players, except: [:index]

  get "/scouting", to: "scouting_reports#index", as: :scouting
  get "/scouting-report", to: "scouting_reports#new", as: :new_scouting_report
  post "/scouting-report", to: "scouting_reports#create", as: :scouting_reports
  patch "/scouting-report", to: "scouting_reports#update", as: :scouting_report

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
