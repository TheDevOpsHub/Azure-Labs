variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group for Azure Front Door."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "front_door_sku_name" {
  description = "SKU (pricing tier) for Azure Front Door (e.g., Standard_AzureFrontDoor)."
  type        = string
}

# variable "front_door_custom_domain" {
#   description = "Custom domain name to associate with Azure Front Door (optional)."
#   type        = string
# }

variable "app_service_default_hostname" {
  description = "Default hostname of the App Service (backend API) for routing."
  type        = string
}

variable "static_webapp_default_hostname" {
  description = "Default hostname of the Static Web App (frontend) for routing."
  type        = string
}
