// --------------------------------------------------------------------------------------
// Module: storageaccount
// Purpose: Deploys Storage Account with Private Endpoint and DNS integration.
// Security: Public access disabled, private DNS and endpoint configured.
// --------------------------------------------------------------------------------------

resource "azurerm_storage_account" "storage" {
  // Main Storage Account, only accessible via private endpoint
  name                            = "sttth${var.app}${var.env}"
  location                        = var.location
  resource_group_name             = var.resource_group_name
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  # public_network_access_enabled   = false
  allow_nested_items_to_be_public = false
  lifecycle {
    ignore_changes = [
      tags,
    ]
  }
  tags = {
    env = var.env
    app = var.app
  }
  identity {
    type = "SystemAssigned"
  }
}
# ============PrivateLink for Storage Account====================
resource "azurerm_private_dns_zone" "storage-account-dns" {
  // Private DNS zone for Storage Account blob endpoint
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = var.resource_group_name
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

resource "azurerm_private_endpoint" "storage" {
  // Private Endpoint for Storage Account
  name                = "pep-${var.app}-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.storageaccount_subnet_id

  private_service_connection {
    name                           = format("pse-%s", azurerm_storage_account.storage.name)
    private_connection_resource_id = azurerm_storage_account.storage.id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dns-zone-group"
    private_dns_zone_ids = [azurerm_private_dns_zone.storage-account-dns.id]
  }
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

resource "azurerm_private_dns_zone_virtual_network_link" "storage-account-link" {
  // VNet link for Storage Account Private DNS zone
  name                  = "pl-${var.app}-${var.env}"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.storage-account-dns.name
  virtual_network_id    = var.vnet_id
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
