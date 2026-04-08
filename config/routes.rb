Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"
  resources :pomodoro_sessions, only: [ :index, :create, :update ]
  get "stats", to: "stats#show"
  get "calendar", to: "stats#calendar"
  get "sitemap.xml", to: "sitemaps#index", defaults: { format: :xml }
  resource :session, only: [ :new, :create, :destroy ]
  resources :forum_topics do
    resources :forum_posts, only: [ :create ]
  end
  resources :radios, only: [ :index ]
  resources :users, only: [ :new, :create ]
  get "style-test", to: "style_test#index"
end
