# storageaccount.tf
# Create a storage account
resource "azurerm_storage_account" "main" {
  name                     = "demostorage${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type

  tags = {
    Environment = var.environment
    Purpose     = "FrontDoor Integration"
  }
}

# Create a container for demo content
resource "azurerm_storage_container" "main" {
  name                  = var.container_name
  storage_account_name  = azurerm_storage_account.main.name
  container_access_type = "blob" # Public read access for blobs
  # container_access_type = "private"
}


# Create a sample blob for testing
resource "azurerm_storage_blob" "sample" {
  name                   = "sample.txt"
  storage_account_name   = azurerm_storage_account.main.name
  storage_container_name = azurerm_storage_container.main.name
  type                   = "Block"
  source_content         = "Hello from Azure Front Door with Storage!"
  content_type           = "text/plain"
}
