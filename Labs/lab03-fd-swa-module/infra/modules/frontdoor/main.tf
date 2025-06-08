locals {
  front_door_profile_name  = "${var.org}-afd-${var.app}-${var.env}"
  front_door_endpoint_name = "${var.org}-afd-${var.app}-${var.env}"
  # App1
  demoapp_spa01_origin_name       = "demoapp-spa01-origin"
  demoapp_spa01_origin_group_name = "demoapp-spa01-origin-group"
  demoapp_spa01_route_name        = "demoapp-spa01-route"
  demoapp_spa01_route_patterns    = "/app1/*"
  demoapp_spa01_route_patterns_1  = "/app1"

  # App2
  demoapp_spa02_origin_name       = "demoapp-spa02-origin"
  demoapp_spa02_origin_group_name = "demoapp-spa02-origin-group"
  demoapp_spa02_route_name        = "demoapp-spa02-route"
  demoapp_spa02_route_patterns    = "/app2/*"
  demoapp_spa02_route_patterns_1  = "/app2"

  # Redirects demo route
  redirect_demo_route_name        = "demoredirect-google-route"
}

resource "azurerm_cdn_frontdoor_profile" "profile_front_door" {
  name                = local.front_door_profile_name
  resource_group_name = var.resource_group_name
  sku_name            = var.front_door_sku_name
  tags = {
    biz    = var.biz
    env    = var.env
    app    = var.app
    domain = var.domain
    # owner   = var.owner
  }
}

resource "azurerm_cdn_frontdoor_endpoint" "frontdoor_endpoint" {
  name                     = local.front_door_endpoint_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  tags = {
    biz    = var.biz
    env    = var.env
    app    = var.app
    domain = var.domain
    # owner   = var.owner
  }
}

# custom domain
resource "azurerm_cdn_frontdoor_custom_domain" "custom_domain" {
  name                     = "custom-domain-${var.app}-${var.env}"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  host_name                = var.front_door_custom_domain
  tls {
    certificate_type = "ManagedCertificate"
  }
}


# ****demoapp front door manager start****
### APP-01
resource "azurerm_cdn_frontdoor_origin_group" "spa01_origin_group" {
  name                     = local.demoapp_spa01_origin_group_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  session_affinity_enabled = true

  load_balancing {
    sample_size                 = 4
    successful_samples_required = 3
  }

  health_probe {
    path                = "/"
    request_type        = "HEAD"
    protocol            = "Https"
    interval_in_seconds = 100
  }
}

resource "azurerm_cdn_frontdoor_origin" "app_service_spa01_origin" {
  name                          = local.demoapp_spa01_origin_name
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.spa01_origin_group.id

  enabled                        = true
  host_name                      = var.static_webapp01_default_hostname
  http_port                      = 80
  https_port                     = 443
  origin_host_header             = var.static_webapp01_default_hostname
  priority                       = 1
  weight                         = 1000
  certificate_name_check_enabled = true
}

################# Redirects setup #################
## Docs: https://learn.microsoft.com/en-us/azure/frontdoor/front-door-url-redirect?pivots=front-door-standard-premium
## Flow:  Origin Group -> Route -> Rule Set -> Rule
resource "azurerm_cdn_frontdoor_origin_group" "demoredirect" {
  name                     = "demoredirect-originGroup"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  session_affinity_enabled = true

  restore_traffic_time_to_healed_or_new_endpoint_in_minutes = 10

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

resource "azurerm_cdn_frontdoor_origin" "demoredirect" {
  name                          = "demoredirect-origin"
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.demoredirect.id
  enabled                       = true

  certificate_name_check_enabled = false

  host_name          = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.host_name
  http_port          = 80
  https_port         = 443
  origin_host_header = "contoso.com"
  priority           = 1
  weight             = 500
}

resource "azurerm_cdn_frontdoor_route" "default_route" {
  name                          = local.redirect_demo_route_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.demoredirect.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.demoredirect.id]
  cdn_frontdoor_origin_path     = "/"
  supported_protocols           = ["Http", "Https"]
  patterns_to_match = [
    "/googledemo",
    "/googledemo1",
    "/googledemo2"
  ]
  forwarding_protocol             = "MatchRequest"
  link_to_default_domain          = true
  https_redirect_enabled          = true
  cdn_frontdoor_custom_domain_ids = [azurerm_cdn_frontdoor_custom_domain.custom_domain.id]
  # Associate the rule set to the route.
  cdn_frontdoor_rule_set_ids = [azurerm_cdn_frontdoor_rule_set.demoredirect.id]
  # lifecycle {
  #   ignore_changes = [
  #     cdn_frontdoor_custom_domain_ids,
  #   ]
  # }
  # cache {
  #   query_string_caching_behavior = "UseQueryString"
  # }
}

resource "azurerm_cdn_frontdoor_rule_set" "demoredirect" {
  name                     = "demoredirectruleset"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
}

resource "azurerm_cdn_frontdoor_rule" "demoredirect" {
  depends_on = [azurerm_cdn_frontdoor_origin_group.demoredirect, azurerm_cdn_frontdoor_origin.demoredirect]

  name                      = "demoredirectrule"
  cdn_frontdoor_rule_set_id = azurerm_cdn_frontdoor_rule_set.demoredirect.id
  order                     = 1
  behavior_on_match         = "Continue"

  actions {
    # route_configuration_override_action {
    #   cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.demoredirect.id
    #   forwarding_protocol           = "HttpsOnly"
    #   query_string_caching_behavior = "IncludeSpecifiedQueryStrings"
    #   query_string_parameters       = ["foo", "clientIp={client_ip}"]
    #   compression_enabled           = true
    #   cache_behavior                = "OverrideIfOriginMissing"
    #   cache_duration                = "365.23:59:59"
    # }

    url_redirect_action {
      # redirect_type        = "PermanentRedirect"
      redirect_type     = "Moved"
      redirect_protocol = "MatchRequest"
      # query_string         = "clientIp={client_ip}"
      destination_path     = "/"
      destination_hostname = "google.com"
      destination_fragment = "UrlRedirect"
    }
  }
  conditions {
    url_path_condition {
      operator         = "Equal"
      negate_condition = false
      match_values     = ["googledemo", "googledemo1", "googledemo2"]
      transforms       = ["Lowercase", "Trim"]
    }
  }
}


## Routing
################# Routing setup #################

## SPA-01
resource "azurerm_cdn_frontdoor_route" "spa01_route" {
  name                          = local.demoapp_spa01_route_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.spa01_origin_group.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.app_service_spa01_origin.id]
  cdn_frontdoor_origin_path     = "/"
  supported_protocols           = ["Http", "Https"]
  patterns_to_match = [
    "${local.demoapp_spa01_route_patterns}",
    "${local.demoapp_spa01_route_patterns_1}"
  ]
  forwarding_protocol             = "MatchRequest"
  link_to_default_domain          = true
  https_redirect_enabled          = true
  cdn_frontdoor_custom_domain_ids = [azurerm_cdn_frontdoor_custom_domain.custom_domain.id]
  # lifecycle {
  #   ignore_changes = [
  #     cdn_frontdoor_custom_domain_ids,
  #   ]
  # }
  # cache {
  #   query_string_caching_behavior = "UseQueryString"
  # }
}

### SPA-02
resource "azurerm_cdn_frontdoor_origin_group" "spa02_origin_group" {
  name                     = local.demoapp_spa02_origin_group_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  session_affinity_enabled = true

  load_balancing {
    sample_size                 = 4
    successful_samples_required = 3
  }

  health_probe {
    path                = "/"
    request_type        = "HEAD"
    protocol            = "Https"
    interval_in_seconds = 100
  }
}

resource "azurerm_cdn_frontdoor_origin" "app_service_spa02_origin" {
  name                          = local.demoapp_spa02_origin_name
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.spa02_origin_group.id

  enabled                        = true
  host_name                      = var.static_webapp02_default_hostname
  http_port                      = 80
  https_port                     = 443
  origin_host_header             = var.static_webapp02_default_hostname
  priority                       = 1
  weight                         = 1000
  certificate_name_check_enabled = true
}

resource "azurerm_cdn_frontdoor_route" "spa02_route" {
  name                          = local.demoapp_spa02_route_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.spa02_origin_group.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.app_service_spa02_origin.id]
  cdn_frontdoor_origin_path     = "/"
  supported_protocols           = ["Http", "Https"]
  patterns_to_match = [
    "${local.demoapp_spa02_route_patterns}",
    "${local.demoapp_spa02_route_patterns_1}"
  ]
  forwarding_protocol             = "MatchRequest"
  link_to_default_domain          = true
  https_redirect_enabled          = true
  cdn_frontdoor_custom_domain_ids = [azurerm_cdn_frontdoor_custom_domain.custom_domain.id]
  # lifecycle {
  #   ignore_changes = [
  #     cdn_frontdoor_custom_domain_ids,
  #   ]
  # }
  # cache {
  #   query_string_caching_behavior = "UseQueryString"
  # }
}

# ****demoapp front door manager end****
