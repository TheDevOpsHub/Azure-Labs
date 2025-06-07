resource "azurerm_cdn_frontdoor_profile" "main" {
  name                = var.frontdoor_name
  resource_group_name = azurerm_resource_group.main.name
  sku_name            = "Standard_AzureFrontDoor"

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# Origin Group for App1
resource "azurerm_cdn_frontdoor_origin_group" "app1" {
  name                     = "app1-origin-group"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id

  load_balancing {
    additional_latency_in_milliseconds = 50
    sample_size                        = 4
    successful_samples_required        = 2
  }

  health_probe {
    interval_in_seconds = 100
    path                = "/"
    protocol            = "Https"
    request_type        = "HEAD"
  }
}

# Origin Group for App2
resource "azurerm_cdn_frontdoor_origin_group" "app2" {
  name                     = "app2-origin-group"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id

  load_balancing {
    additional_latency_in_milliseconds = 50
    sample_size                        = 4
    successful_samples_required        = 2
  }

  health_probe {
    interval_in_seconds = 100
    path                = "/"
    protocol            = "Https"
    request_type        = "HEAD"
  }
}

# Origin for App1
resource "azurerm_cdn_frontdoor_origin" "app1" {
  name                          = "app1-origin"
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.app1.id

  enabled                        = true
  host_name                      = azurerm_static_web_app.app1.default_host_name
  http_port                      = 80
  https_port                     = 443
  origin_host_header             = azurerm_static_web_app.app1.default_host_name
  priority                       = 1
  weight                         = 1000
  certificate_name_check_enabled = true
}

# Origin for App2
resource "azurerm_cdn_frontdoor_origin" "app2" {
  name                          = "app2-origin"
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.app2.id

  enabled                        = true
  host_name                      = azurerm_static_web_app.app2.default_host_name
  http_port                      = 80
  https_port                     = 443
  origin_host_header             = azurerm_static_web_app.app2.default_host_name
  priority                       = 1
  weight                         = 1000
  certificate_name_check_enabled = true
}

# Endpoint
resource "azurerm_cdn_frontdoor_endpoint" "main" {
  name                     = "${var.frontdoor_name}-endpoint"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# Route for App1
resource "azurerm_cdn_frontdoor_route" "app1" {
  name                          = "app1-route"
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.main.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.app1.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.app1.id]

  supported_protocols    = ["Http", "Https"]
  patterns_to_match      = ["/app1", "/app1/*"]
  forwarding_protocol    = "HttpsOnly"
  link_to_default_domain = true
  https_redirect_enabled = true

  cache {
    query_string_caching_behavior = "IgnoreQueryString"
    compression_enabled           = true
    content_types_to_compress     = ["text/html", "text/css", "application/javascript"]
  }
}

# Route for App2
resource "azurerm_cdn_frontdoor_route" "app2" {
  name                          = "app2-route"
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.main.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.app2.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.app2.id]

  supported_protocols    = ["Http", "Https"]
  patterns_to_match      = ["/app2", "/app2/*"]
  forwarding_protocol    = "HttpsOnly"
  link_to_default_domain = true
  https_redirect_enabled = true

  cache {
    query_string_caching_behavior = "IgnoreQueryString"
    compression_enabled           = true
    content_types_to_compress     = ["text/html", "text/css", "application/javascript"]
  }
}