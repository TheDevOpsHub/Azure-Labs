
# Configure Azure Storage Account Backend for Terraform
terraform {

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.101.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tf-infrastructure"
    storage_account_name = "tungdemoapptfdev"
    container_name       = "tungcont-demoapp-dev"
    key                  = "tfstate-lab12-dev"
  }
}

# Configure the Microsoft Azure Providers
provider "azurerm" {
  skip_provider_registration = "true"
  features {}
}
