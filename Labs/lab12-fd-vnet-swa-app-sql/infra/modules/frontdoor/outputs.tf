output "frontdoor_endpoint_hostname" {
  description = "The hostname of the Azure Front Door endpoint."
  value       = azurerm_cdn_frontdoor_endpoint.frontdoor_endpoint.host_name
}