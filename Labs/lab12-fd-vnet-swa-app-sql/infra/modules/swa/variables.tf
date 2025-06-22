variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group for the Static Web App."
  type        = string
}

variable "location" {
  description = "Azure region for the Static Web App."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "static_webapp_sku_tier" {
  description = "SKU (pricing tier) for the Azure Static Web App (e.g., Free, Standard)."
  type        = string
}
