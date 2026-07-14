############################################################
# Alert Route
############################################################

resource "rootly_alert_route" "grafana_cpu_route" {

  name = "Grafana CPU Alert Route"

  enabled = true

  alerts_source_ids = [
    rootly_alerts_source.grafana.id
  ]

  owning_team_ids = [
    rootly_team.acme.id
  ]

  ##########################################################
  # CPU Alert Rule
  ##########################################################

  rules {

    name = "High CPU Alert"

    destinations {

      target_type = "EscalationPolicy"

      target_id = rootly_escalation_policy.primary.id

    }


    ###################################
    # Team
    ###################################

    destinations {

      target_type = "Group"

      target_id = rootly_team.acme.id

    }

    ##################################
    # Service
    ###################################

    destinations {

      target_type = "Service"

      target_id = rootly_service.inventory_api.id

    }

    ###################################
    # Functionality
    ###################################

    destinations {

      target_type = "Functionality"

      target_id = rootly_functionality.inventory_management.id

    }



    condition_groups {

      position = 1

      conditions {

        conditionable_type = "AlertField"

        conditionable_id = data.rootly_alert_field.title.id

        property_field_type = "alert_field"

        property_field_condition_type = "contains"

        property_field_value = "CPU"

      }

    }

  }

  ##########################################################
  # Default Rule
  ##########################################################

  rules {

    fallback_rule = true

    destinations {

      target_type = "EscalationPolicy"

      target_id = rootly_escalation_policy.primary.id

    }

  }

}
