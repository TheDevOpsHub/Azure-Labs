output "vnet_name" {
  description = "The name of the deployed Virtual Network."
  value       = azurerm_virtual_network.vnet.name
}

output "vnet_id" {
  description = "The resource ID of the deployed Virtual Network."
  value       = azurerm_virtual_network.vnet.id
}

output "webapp_subnet_id" {
  description = "The resource ID of the subnet used for the App Service."
  value       = azurerm_subnet.webapp_subnet.id
}

output "sql_subnet_id" {
  description = "The resource ID of the subnet used for the Azure SQL Private Endpoint."
  value       = azurerm_subnet.sql_subnet.id
}

output "storageaccount_subnet_id" {
  description = "The resource ID of the subnet used for the Storage Account Private Endpoint."
  value       = azurerm_subnet.storageaccount_subnet.id
}
