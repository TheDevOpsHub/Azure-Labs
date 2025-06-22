// --------------------------------------------------------------------------------------
// Module: frontdoor
// Purpose: Deploys Azure Front Door Standard for global load balancing and routing.
// Routes: SPA frontend and Web API, with custom patterns and health probes.
// --------------------------------------------------------------------------------------

/*
  Locals for consistent naming and route patterns.
  - SPA routes handle frontend traffic (e.g., /demoapp, /demoapp/*)
  - Web API routes handle backend API traffic (e.g., /demoapp-api/*)
*/
locals {
  front_door_profile_name             = "afd-${var.app}-${var.env}"
  front_door_endpoint_name            = "afd-${var.app}-${var.env}"

  # SPA (Static Web App) origin and routing
  demowebapp_spa_origin_name          = "demowebapp-spa-origin"
  demowebapp_spa_origin_group_name    = "demowebapp-spa-origin-group"
  demowebapp_spa_route_name           = "demowebapp-spa-route"
  demowebapp_spa_route_patterns       = "/demoapp/*"
  demowebapp_spa_route_patterns_1     = "/demoapp"

  # Web API (App Service) origin and routing
  demowebapp_webapi_origin_name       = "demowebapp-webapi-origin"
  demowebapp_webapi_origin_group_name = "demowebapp-webapi-origin-group"
  demowebapp_webapi_route_name        = "demowebapp-webapi-route"
  demowebapp_webapi_route_pattern     = "/demoapp-api/*"
}

# ------------------- Front Door Profile & Endpoint -------------------
resource "azurerm_cdn_frontdoor_profile" "profile_front_door" {
  // Main Front Door profile for global entry point
  name                = local.front_door_profile_name
  resource_group_name = var.resource_group_name
  sku_name            = var.front_door_sku_name
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_cdn_frontdoor_endpoint" "frontdoor_endpoint" {
  // Endpoint for Front Door traffic
  name                     = local.front_door_endpoint_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  tags = {
    env = var.env
    app = var.app
  }
}

# ------------------- SPA (Frontend) Routing -------------------
resource "azurerm_cdn_frontdoor_origin_group" "spa_origin_group" {
  // Origin group for SPA frontend (Static Web App)
  name                     = local.demowebapp_spa_origin_group_name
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

resource "azurerm_cdn_frontdoor_origin" "app_service_spa_origin" {
  // SPA origin pointing to Static Web App
  name                          = local.demowebapp_spa_origin_name
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.spa_origin_group.id
  enabled                       = true
  host_name                     = var.static_webapp_default_hostname
  http_port                     = 80
  https_port                    = 443
  origin_host_header            = var.static_webapp_default_hostname
  priority                      = 1
  weight                        = 1000
  certificate_name_check_enabled = true
}

resource "azurerm_cdn_frontdoor_route" "spa_route" {
  // Route for SPA frontend traffic (serves /demoapp and /demoapp/*)
  name                          = local.demowebapp_spa_route_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.spa_origin_group.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.app_service_spa_origin.id]
  cdn_frontdoor_origin_path     = "/"
  supported_protocols           = ["Http", "Https"]
  patterns_to_match             = [
    local.demowebapp_spa_route_patterns,
    local.demowebapp_spa_route_patterns_1
  ]
  forwarding_protocol           = "MatchRequest"
  link_to_default_domain        = true
  https_redirect_enabled        = true
  # cdn_frontdoor_custom_domain_ids = [azurerm_cdn_frontdoor_custom_domain.custom_domain.id]
}

# ------------------- Web API (Backend) Routing -------------------
resource "azurerm_cdn_frontdoor_origin_group" "webapi_origin_group" {
  // Origin group for Web API backend (App Service)
  name                     = local.demowebapp_webapi_origin_group_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.profile_front_door.id
  session_affinity_enabled = false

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

resource "azurerm_cdn_frontdoor_origin" "webapi_origin" {
  // Web API origin pointing to App Service
  name                          = local.demowebapp_webapi_origin_name
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.webapi_origin_group.id
  enabled                       = true
  host_name                     = var.app_service_default_hostname
  http_port                     = 80
  https_port                    = 443
  origin_host_header            = var.app_service_default_hostname
  priority                      = 1
  weight                        = 1000
  certificate_name_check_enabled = true
}

resource "azurerm_cdn_frontdoor_route" "webapi_route" {
  // Route for Web API traffic (serves /demoapp-api/*)
  name                          = local.demowebapp_webapi_route_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.webapi_origin_group.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.webapi_origin.id]
  cdn_frontdoor_origin_path     = "/"
  supported_protocols           = ["Http", "Https"]
  patterns_to_match             = [local.demowebapp_webapi_route_pattern]
  forwarding_protocol           = "MatchRequest"
  link_to_default_domain        = true
  https_redirect_enabled        = true
  # cdn_frontdoor_custom_domain_ids = [azurerm_cdn_frontdoor_custom_domain.custom_domain.id]
}
