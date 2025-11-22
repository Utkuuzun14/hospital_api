Rails.application.routes.draw do
  get "doctors", to: "doctors#index"
  get "doctors/available", to: "doctors#available"
  post "appointments", to: "appointments#create"
end
