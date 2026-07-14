resource "rootly_service" "inventory_api" {
  name        = "Inventory API"
  description = "Inventory API service for Terraform Lab"
  color       = "#2196F3"

  owner_group_ids = [
    rootly_team.acme.id
  ]

  escalation_policy_id = rootly_escalation_policy.primary.id

}

