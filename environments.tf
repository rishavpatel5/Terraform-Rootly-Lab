resource "rootly_environment" "development" {
  name        = "Development"
  description = "Development environment"
  color       = "#4CAF50"
}

resource "rootly_environment" "staging" {
  name        = "Staging"
  description = "Staging environment"
  color       = "#FFC107"
}


resource "rootly_environment" "production" {
  name        = "Production"
  description = "Production environment"
  color       = "#ff0707ff"
}
