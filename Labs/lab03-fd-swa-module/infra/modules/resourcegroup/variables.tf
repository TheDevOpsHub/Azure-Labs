variable "app" {
  description = "Application name"
  type        = string
}

variable "env" {
  description = "Environment (e.g., dev, prod)"
  type        = string
}

variable "location" {
  description = "Azure location for the resource group"
  type        = string
}

variable "biz" {
  description = "Business unit"
  type        = string
}

variable "domain" {
  description = "Domain or department name"
  type        = string
}


variable "name" {
  description = "Name of the resource group"
  type        = string
}

# Optional
# variable "owner" {
#   description = "Owner of the resource"
#   type        = string
# }
