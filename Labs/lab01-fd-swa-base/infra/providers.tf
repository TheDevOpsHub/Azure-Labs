terraform {
  required_version = "~>1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.63"
    }
    azapi = {
      source  = "Azure/azapi"
      version = "~> 1.7"
    }
  }
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
  client_id       = var.client_id
  tenant_id       = var.tenant_id
  client_secret   = var.client_secret  
  subscription_id = var.subscription_id
  
}

provider "azapi" {
  client_id       = var.client_id
  tenant_id       = var.tenant_id
  client_secret   = var.client_secret  
  subscription_id = var.subscription_id
}
