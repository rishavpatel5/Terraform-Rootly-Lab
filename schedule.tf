###############################
# Primary Schedule
###############################

resource "rootly_schedule" "primary" {

  name = "Primary Schedule"

  owner_user_id = data.rootly_user.me.id

  owner_group_ids = [
    rootly_team.acme.id
  ]

  all_time_coverage = true

}

###############################
# Rotation
###############################

resource "rootly_schedule_rotation" "primary" {

  schedule_id = rootly_schedule.primary.id

  name = "24x7 Rotation"

  active_all_week = true

  active_time_type = "custom"

  position = 1

  schedule_rotationable_type = "ScheduleDailyRotation"

  schedule_rotationable_attributes = {
    handoff_time = "09:00"
  }

  time_zone = "Asia/Kolkata"

}

###############################
# Add Yourself
###############################

resource "rootly_schedule_rotation_user" "me" {

  schedule_rotation_id = rootly_schedule_rotation.primary.id

  position = 1

  user_id = data.rootly_user.me.id

}
