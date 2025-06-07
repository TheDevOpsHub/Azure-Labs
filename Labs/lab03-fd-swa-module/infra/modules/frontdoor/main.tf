locals {
  front_door_profile_name                         = "${var.org}-afd-${var.app}-${var.env}"
  front_door_endpoint_name                        = "${var.org}-afd-${var.app}-${var.env}"
  # App1
  demoapp_spa01_origin_name                  = "demoapp-spa01-origin"
  demoapp_spa01_origin_group_name            = "demoapp-spa01-origin-group"
  demoapp_spa01_route_name                   = "demoapp-spa01-route"
  demoapp_spa01_route_patterns               = "/app1/*"
  demoapp_spa01_route_patterns_1             = "/app1"

  # App2
  demoapp_spa02_origin_name                  = "demoapp-spa02-origin"
  demoapp_spa02_origin_group_name            = "demoapp-spa02-origin-group"
  demoapp_spa02_route_name                   = "demoapp-spa02-route"
  demoapp_spa02_route_patterns               = "/app2/*"
  demoapp_spa02_route_patterns_1             = "/app2"
}

resource "azurerm_cdn_frontdoor_profile" "profile_front_door" {
  name                            = local.front_door_profile_name
  resource_group_name             = var.resource_group_name
  sku_name                        = var.front_door_sku_name
  tags = {
    biz     = var.biz
    env     = var.env
    app     = var.app
    domain  = var.domain
    # owner   = var.owner
  }
}

resource "azurerm_cdn_frontdoor_endpoint" "frontdoor_endpoint" {
  name                            = local.front_door_endpoint_name
  cdn_frontdoor_profile_id        = azurerm_cdn_frontdoor_profile.profile_front_door.id
  tags = {
    biz     = var.biz
    env     = var.env
    app     = var.app
    domain  = var.domain
    # owner   = var.owner
  }
}

# custom domain
resource "azurerm_cdn_frontdoor_custom_domain" "custom_domain" {
  name                            = "custom-domain-${var.app}-${var.env}"
  cdn_frontdoor_profile_id        = azurerm_cdn_frontdoor_profile.profile_front_door.id
  host_name                       = var.front_door_custom_domain
  tls {
    certificate_type = "ManagedCertificate"
  }
}


# ****demoapp front door manager start****
### APP-01
resource "azurerm_cdn_frontdoor_origin_group" "spa01_origin_group" {
  name                            = local.demoapp_spa01_origin_group_name
  cdn_frontdoor_profile_id        = azurerm_cdn_frontdoor_profile.profile_front_door.id
  session_affinity_enabled        = true

  load_balancing {
    sample_size                   = 4
    successful_samples_required   = 3
  }

  health_probe {
    path                          = "/"
    request_type                  = "HEAD"
    protocol                      = "Https"
    interval_in_seconds           = 100
  }
}

resource "azurerm_cdn_frontdoor_origin" "app_service_spa01_origin" {
  name                            = local.demoapp_spa01_origin_name
  cdn_frontdoor_origin_group_id   = azurerm_cdn_frontdoor_origin_group.spa01_origin_group.id

  enabled                         = true
  host_name                       = var.static_webapp01_default_hostname
  http_port                       = 80
  https_port                      = 443
  origin_host_header              = var.static_webapp01_default_hostname
  priority                        = 1
  weight                          = 1000
  certificate_name_check_enabled  = true
}

resource "azurerm_cdn_frontdoor_route" "spa01_route" {
  name                            = local.demoapp_spa01_route_name
  cdn_frontdoor_endpoint_id       = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id   = azurerm_cdn_frontdoor_origin_group.spa01_origin_group.id
  cdn_frontdoor_origin_ids        = [azurerm_cdn_frontdoor_origin.app_service_spa01_origin.id]
  cdn_frontdoor_origin_path       = "/"
  supported_protocols             = ["Http", "Https"]
  patterns_to_match               = [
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

### APP-02
resource "azurerm_cdn_frontdoor_origin_group" "spa02_origin_group" {
  name                            = local.demoapp_spa02_origin_group_name
  cdn_frontdoor_profile_id        = azurerm_cdn_frontdoor_profile.profile_front_door.id
  session_affinity_enabled        = true

  load_balancing {
    sample_size                   = 4
    successful_samples_required   = 3
  }

  health_probe {
    path                          = "/"
    request_type                  = "HEAD"
    protocol                      = "Https"
    interval_in_seconds           = 100
  }
}

resource "azurerm_cdn_frontdoor_origin" "app_service_spa02_origin" {
  name                            = local.demoapp_spa02_origin_name
  cdn_frontdoor_origin_group_id   = azurerm_cdn_frontdoor_origin_group.spa02_origin_group.id

  enabled                         = true
  host_name                       = var.static_webapp02_default_hostname
  http_port                       = 80
  https_port                      = 443
  origin_host_header              = var.static_webapp02_default_hostname
  priority                        = 1
  weight                          = 1000
  certificate_name_check_enabled  = true
}

resource "azurerm_cdn_frontdoor_route" "spa02_route" {
  name                            = local.demoapp_spa02_route_name
  cdn_frontdoor_endpoint_id       = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id   = azurerm_cdn_frontdoor_origin_group.spa02_origin_group.id
  cdn_frontdoor_origin_ids        = [azurerm_cdn_frontdoor_origin.app_service_spa02_origin.id]
  cdn_frontdoor_origin_path       = "/"
  supported_protocols             = ["Http", "Https"]
  patterns_to_match               = [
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