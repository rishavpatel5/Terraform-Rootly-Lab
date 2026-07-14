resource "rootly_functionality" "inventory_management" {
  name                 = "Inventory Management"
  description          = "Core inventory operations"
  color                = "#8A2BE2"
  escalation_policy_id = rootly_escalation_policy.primary.id
}

resource "rootly_functionality" "product_search" {
  name        = "Product Search"
  description = "Search inventory products"
  color       = "#1E90FF"
}

resource "rootly_functionality" "order_processing" {
  name        = "Order Processing"
  description = "Order creation and processing"
  color       = "#32CD32"
}

