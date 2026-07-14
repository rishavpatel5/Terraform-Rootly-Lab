#####################################
# Escalation Policy
#####################################

resource "rootly_escalation_policy" "primary" {

  name = "Primary Escalation Policy"

  description = "Terraform Demo Escalation Policy"

  group_ids = [
    rootly_team.acme.id
  ]

  repeat_count = 3

}

#####################################
# Default Escalation Path
#####################################

resource "rootly_escalation_path" "default" {

  name = "Default"

  default = true

  escalation_policy_id = rootly_escalation_policy.primary.id

}

#####################################
# Level 1
#####################################

resource "rootly_escalation_level" "level1" {

  escalation_policy_id = rootly_escalation_policy.primary.id

  escalation_policy_path_id = rootly_escalation_path.default.id

  position = 1

  notification_target_params {

    type = "schedule"

    id = rootly_schedule.primary.id

    team_members = "all"

  }

}

#####################################
# Level 2
#####################################

resource "rootly_escalation_level" "level2" {

  escalation_policy_id = rootly_escalation_policy.primary.id

  escalation_policy_path_id = rootly_escalation_path.default.id

  position = 2

  delay = 1

  paging_strategy_configuration_strategy = "cycle"

  paging_strategy_configuration_schedule_strategy = "everyone"

  notification_target_params {

    type = "schedule"

    id = rootly_schedule.primary.id

    team_members = "all"

  }

}
