data "rootly_alert_field" "title" {
  kind = "title"
}

data "rootly_alert_field" "description" {
  kind = "description"
}

data "rootly_alert_field" "external_url" {
  kind = "external_url"
}

resource "rootly_alerts_source" "grafana" {

  name        = "Grafana Webhook"
  source_type = "grafana"

  #################################################
  # Alert Field Mapping
  #################################################

  alert_source_fields_attributes {
    alert_field_id = data.rootly_alert_field.title.id
    template_body  = "{{ .title }}"
  }

  alert_source_fields_attributes {
    alert_field_id = data.rootly_alert_field.description.id
    template_body  = "{{ .message }}"
  }

  alert_source_fields_attributes {
    alert_field_id = data.rootly_alert_field.external_url.id
    template_body  = "{{ .externalURL }}"
  }

  #################################################
  # Deduplication
  #################################################

  deduplicate_alerts_by_key = true
  deduplication_key_kind    = "payload"
  deduplication_key_path    = "$.alerts[0].fingerprint"

  #################################################
  # Generic Webhook Behaviour
  #################################################

  sourceable_attributes {

    auto_resolve = true

    resolve_state = "$.status"

    field_mappings_attributes {
      field     = "external_id"
      json_path = "$.groupKey"
    }

    field_mappings_attributes {
      field     = "state"
      json_path = "$.status"
    }

    field_mappings_attributes {
      field     = "alert_title"
      json_path = "$.title"
    }

    field_mappings_attributes {
      field     = "alert_external_url"
      json_path = "$.externalURL"
    }
  }
}
