variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group for Application Insights and Log Analytics."
  type        = string
}

variable "location" {
  description = "Azure region for Application Insights and Log Analytics."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}
