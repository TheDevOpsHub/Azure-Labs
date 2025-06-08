variable "org" {
  description = "Organization short code (e.g., demoorg)"
  type        = string
}

variable "app" {
  description = "Application name (e.g., myapp)"
  type        = string
}

variable "env" {
  description = "Environment (e.g., dev, staging, prod)"
  type        = string
}

variable "front_door_sku_name" {
  description = "SKU of Front Door: Standard_AzureFrontDoor or Premium_AzureFrontDoor"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "front_door_custom_domain" {
  description = "The custom domain name (must already be validated)"
  type        = string
}
variable "location" {
  description = "Azure region where resources will be deployed"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
}
