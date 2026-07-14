terraform {
  required_version = ">= 1.5.0"

  required_providers {
    rootly = {
      source  = "rootlyhq/rootly"
      version = "~> 5.10"
    }
  }
}
