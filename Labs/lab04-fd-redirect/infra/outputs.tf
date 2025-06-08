output "front_door_name" {
  description = "Name of the Azure Front Door profile"
  value       = azurerm_cdn_frontdoor_profile.profile.name
}

output "front_door_default_domain" {
  description = "Azure-provided domain for the Front Door"
  value       = azurerm_cdn_frontdoor_endpoint.endpoint.host_name
}

output "front_door_custom_domain" {
  description = "Custom domain assigned to Front Door"
  value       = var.front_door_custom_domain
}

