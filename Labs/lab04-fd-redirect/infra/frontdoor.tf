# frontdoor.tf

locals {
  front_door_profile_name  = "${var.org}-afd-${var.app}-${var.env}"
  front_door_endpoint_name = "${var.org}-afd-${var.app}-${var.env}"
}

resource "azurerm_cdn_frontdoor_profile" "profile" {
  depends_on = [azurerm_resource_group.demo_rg]

  name                = local.front_door_profile_name
  resource_group_name = var.resource_group_name
  sku_name            = var.front_door_sku_name
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_cdn_frontdoor_endpoint" "endpoint" {
  name                     = local.front_door_endpoint_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile.id
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_cdn_frontdoor_custom_domain" "custom" {
  name                     = "custom-domain-${var.app}-${var.env}"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile.id
  host_name                = var.front_door_custom_domain
  tls {
    certificate_type = "ManagedCertificate"
  }
}

resource "azurerm_cdn_frontdoor_origin_group" "redirect" {
  name                     = "redirectOriginGroup"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile.id
  session_affinity_enabled = false

  health_probe {
    interval_in_seconds = 240
    path                = "/healthProbe"
    protocol            = "Https"
    request_type        = "GET"
  }

  load_balancing {
    additional_latency_in_milliseconds = 0
    sample_size                        = 16
    successful_samples_required        = 3
  }
}

resource "azurerm_cdn_frontdoor_origin" "redirect" {
  name                          = "redirectOrigin"
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.redirect.id
  enabled                       = true

  host_name                      = azurerm_cdn_frontdoor_endpoint.endpoint.host_name
  origin_host_header             = var.front_door_custom_domain
  certificate_name_check_enabled = false
  http_port                      = 80
  https_port                     = 443
}

resource "azurerm_cdn_frontdoor_rule_set" "redirect" {
  name                     = "redirectRuleSet"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile.id
}

locals {
  redirect_mappings = {
    "google"  = "google.com"
    "youtube" = "youtube.com"
    "tiktok"  = "tiktok.com"
  }

  # Create ordered list of redirect mappings with unique order values
  redirect_mappings_ordered = {
    for idx, key in keys(local.redirect_mappings) : key => {
      destination = local.redirect_mappings[key]
      order       = idx + 1
    }
  }
}

resource "azurerm_cdn_frontdoor_rule" "redirect" {
  for_each = local.redirect_mappings_ordered

  name                      = replace(each.key, "/", "")
  cdn_frontdoor_rule_set_id = azurerm_cdn_frontdoor_rule_set.redirect.id
  order                     = each.value.order
  behavior_on_match         = "Continue"

  conditions {
    url_path_condition {
      operator     = "Equal"
      match_values = [each.key]
      transforms   = ["Lowercase", "Trim"]
    }
  }

  actions {
    url_redirect_action {
      redirect_type        = "Moved"
      redirect_protocol    = "MatchRequest"
      destination_hostname = each.value.destination
      destination_path     = "/"
    }
  }
}

resource "azurerm_cdn_frontdoor_route" "redirect" {
  name                          = "redirectRoute"
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.redirect.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.redirect.id]
  supported_protocols           = ["Http", "Https"]
  # patterns_to_match             = keys(local.redirect_mappings)
  patterns_to_match      = [for key in keys(local.redirect_mappings) : "/${key}"]
  forwarding_protocol    = "MatchRequest"
  link_to_default_domain = true
  https_redirect_enabled = true
  cdn_frontdoor_custom_domain_ids = [
    azurerm_cdn_frontdoor_custom_domain.custom.id
  ]
  cdn_frontdoor_rule_set_ids = [azurerm_cdn_frontdoor_rule_set.redirect.id]
}
