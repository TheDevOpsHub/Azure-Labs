// --------------------------------------------------------------------------------------
// Module: vnet
// Purpose: Deploys a Virtual Network and all required subnets for the solution.
// Subnets: WebApp, Storage Account, WebApp Integration, SQL, P2S-VPN Gateway
// --------------------------------------------------------------------------------------

resource "azurerm_virtual_network" "vnet" {
  // Main VNet for all resources
  name                = "vnet-${var.app}-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  lifecycle {
    ignore_changes = [
      tags,
    ]
  }
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_subnet" "webapp_subnet" {
  // Subnet for App Service with delegation for serverFarms
  resource_group_name  = var.resource_group_name
  name                 = "snet-${var.app}-app-${var.env}"
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.webapp_subnet
  delegation {
    name = "delegation"
    service_delegation {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}

resource "azurerm_subnet" "storageaccount_subnet" {
  // Subnet for Storage Account Private Endpoint
  resource_group_name  = var.resource_group_name
  name                 = "snet-${var.app}-st-${var.env}"
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.storageaccount_subnet
}

resource "azurerm_subnet" "webapp_integration_subnet" {
  // Subnet for App Service VNet Integration
  resource_group_name  = var.resource_group_name
  name                 = "snet-${var.app}-app-int-${var.env}"
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.webapp_subnet_integration
}

resource "azurerm_subnet" "sql_subnet" {
  // Subnet for Azure SQL Private Endpoint
  resource_group_name  = var.resource_group_name
  name                 = "snet-${var.app}-sql-${var.env}"
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.sql_subnet
}

resource "azurerm_subnet" "p2s-vpn-gateway" {
  // GatewaySubnet for Point-to-Site VPN Gateway
  resource_group_name  = var.resource_group_name
  name                 = "GatewaySubnet"
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.p2s_vpn_gateway_subnet
}
