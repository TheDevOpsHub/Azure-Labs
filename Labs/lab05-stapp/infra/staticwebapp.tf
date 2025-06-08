# ============ Azure Static Webapp ====================================================
# Azure Static Web App
resource "azurerm_static_web_app" "main" {
  depends_on          = [azurerm_resource_group.main]
  name                = var.static_web_app_name
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  sku_tier            = var.sku_tier

  tags = var.tags
}
