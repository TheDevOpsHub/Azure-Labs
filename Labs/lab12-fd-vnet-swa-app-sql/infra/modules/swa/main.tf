// --------------------------------------------------------------------------------------
// Module: swa
// Purpose: Deploys Azure Static Web App for SPA frontend.
// --------------------------------------------------------------------------------------

resource "azurerm_static_web_app" "static-web-app" {
  // Static Web App for hosting frontend assets
  name                = "stapp-${var.app}-${var.env}"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_tier            = var.static_webapp_sku_tier
  tags = {
    env = var.env
    app = var.app
  }
}
