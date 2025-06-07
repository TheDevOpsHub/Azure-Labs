output "frontdoor_endpoint_hostname" {
  description = "The hostname of the Front Door endpoint"
  value       = azurerm_cdn_frontdoor_endpoint.main.host_name
}

output "frontdoor_endpoint_url" {
  description = "The URL of the Front Door endpoint"
  value       = "https://${azurerm_cdn_frontdoor_endpoint.main.host_name}"
}

output "app1_default_hostname" {
  description = "The default hostname of Static Web App 1"
  value       = azurerm_static_web_app.app1.default_host_name
}

output "app2_default_hostname" {
  description = "The default hostname of Static Web App 2"
  value       = azurerm_static_web_app.app2.default_host_name
}

output "app1_url_via_frontdoor" {
  description = "URL to access App1 via Front Door"
  value       = "https://${azurerm_cdn_frontdoor_endpoint.main.host_name}/app1"
}

output "app2_url_via_frontdoor" {
  description = "URL to access App2 via Front Door"
  value       = "https://${azurerm_cdn_frontdoor_endpoint.main.host_name}/app2"
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "app1_api_key" {
  description = "API key for Static Web App 1 deployment"
  value       = azurerm_static_web_app.app1.api_key
  sensitive   = true
}

output "app2_api_key" {
  description = "API key for Static Web App 2 deployment"
  value       = azurerm_static_web_app.app2.api_key
  sensitive   = true
}
