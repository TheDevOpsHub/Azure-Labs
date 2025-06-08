resource "azurerm_static_web_app" "app1" {
  name                = var.app1_name
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  sku_tier            = "Free"
  sku_size            = "Free"

  tags = merge(var.tags, {
    Environment = var.environment
    Application = "App1"
  })
}

resource "azurerm_static_web_app" "app2" {
  name                = var.app2_name
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  sku_tier            = "Free"
  sku_size            = "Free"

  tags = merge(var.tags, {
    Environment = var.environment
    Application = "App2"
  })
}
