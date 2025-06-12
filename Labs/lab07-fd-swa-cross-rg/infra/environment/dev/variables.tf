variable "org" {
  description = "org"
  type        = string
}

variable "biz" {
  description = "business"
  type        = string
}

variable "domain" {
  description = "domain"
  type        = string
}

# variable "owner" {
#   description = "owner"
#   type        = string
# }

variable "app" {
  description = "app"
  type        = string
}

variable "resource_group_name_fd" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "resource_group_name_app1" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "resource_group_name_app2" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "env" {
  description = "Environment tag for resources"
  type        = string
}

variable "static_webapp_sku_tier" {
  description = "Static pricing plan"
  type        = string
}

variable "front_door_sku_name" {
  description = "frontdoor pricing plan"
  type        = string
}

variable "front_door_custom_domain" {
  description = "frontdoor custom domain"
  type        = string
}

variable "static_webapp01" {
  description = "app"
  type        = string
}

variable "static_webapp02" {
  description = "app"
  type        = string
}
