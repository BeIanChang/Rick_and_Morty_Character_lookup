Rails.application.routes.draw do
  root "characters#index"
  get "details/:id", to: "characters#details", as: "details"
end
