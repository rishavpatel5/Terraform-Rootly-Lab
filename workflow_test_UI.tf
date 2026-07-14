############################################
# Terraform Workflow Test
############################################

resource "rootly_workflow_alert" "terraform_ui_test" {

  name        = "Terraform UI Test"
  description = "Terraform workflow test using Grafana alert labels."

  enabled = true

  trigger_params {

    ####################################################
    # Trigger
    ####################################################

    trigger_type = "alert"

    triggers = [
      "alert_created"
    ]

    ####################################################
    # Source
    ####################################################

    alert_condition = "ALL"

    alert_condition_source = "ANY"

    alert_sources = [
      "grafana"
    ]

    alert_condition_label            = "ANY"
    alert_condition_label_use_regexp = false

    alert_condition_status_use_regexp = false

    alert_condition_urgency = "ANY"

    ####################################################
    # Payload
    ####################################################

    alert_condition_payload = "ANY"

    alert_condition_payload_use_regexp = false

    alert_query_payload = "$.alerts[0].labels.alertname"

    alert_payload = [
      "High CPU Utilization - Inventory API"
    ]
  }
}

############################################
# Create Incident
############################################

resource "rootly_workflow_task_create_incident" "terraform_ui_test" {

  workflow_id = rootly_workflow_alert.terraform_ui_test.id

  name = "Create an Incident"

  position = 1

  enabled = true

  skip_on_failure = false

  task_params {

    task_type = "create_incident"

    ####################################################
    # Incident
    ####################################################

    title = "{{ alert.data.alerts[0].labels.alertname }}"

    summary = "{{ alert.data.message }}"

    ####################################################
    # Static Mapping
    ####################################################

    severity_id = rootly_severity.sev1.id

    environment_ids = [
      rootly_environment.production.id
    ]

    service_ids = [
      rootly_service.inventory_api.id
    ]

    functionality_ids = [
      rootly_functionality.inventory_management.id
    ]

    group_ids = [
      rootly_team.acme.id
    ]

    private = false

    custom_fields_mapping = jsonencode({})
  }

}
