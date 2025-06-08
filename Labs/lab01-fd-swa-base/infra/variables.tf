variable "environment" {
  description = "Environment name (dev, qa, prod)"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "client_id" {
  type        = string
  description = "The Client ID for the Service Principal."
}

variable "tenant_id" {
  type        = string
  description = "Tenant id for the Service Principal." 
}

variable "client_secret" {
  type        = string
  description = "The Client Secret for the Service Principal."
}

variable "subscription_id" {
  type        = string
  description = "Subscription ID" 
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "frontdoor_name" {
  description = "Name of the Front Door"
  type        = string
}

variable "app1_name" {
  description = "Name of the first static web app"
  type        = string
}

variable "app2_name" {
  description = "Name of the second static web app"
  type        = string
}

variable "frontdoor_domain" {
  description = "Custom domain for Front Door (optional)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to be applied to all resources"
  type        = map(string)
  default     = {}
}
