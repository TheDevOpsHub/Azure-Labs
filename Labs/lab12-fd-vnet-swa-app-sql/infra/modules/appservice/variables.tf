variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group for the App Service."
  type        = string
}

variable "location" {
  description = "Azure region for the App Service."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "app_service_tier" {
  description = "SKU (pricing tier) for the App Service Plan (e.g., B1, S1, P1v2)."
  type        = string
}

variable "vnet_id" {
  description = "ID of the Virtual Network for VNet integration."
  type        = string
}

variable "webapp_subnet_id" {
  description = "ID of the subnet for the App Service."
  type        = string
}

variable "dotnet_version" {
  description = "The .NET runtime version for the App Service (e.g., v6.0)."
  type        = string
}

variable "app_insight_instrumentation" {
  description = "Instrumentation key for Application Insights."
  type        = string
}

variable "app_insights_connection_string" {
  description = "Connection string for Application Insights."
  type        = string
}
