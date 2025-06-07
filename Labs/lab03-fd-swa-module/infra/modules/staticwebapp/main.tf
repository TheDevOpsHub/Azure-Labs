# ============ Azure Static Webapp ====================================================

resource "azurerm_static_web_app" "static-web-app" {
  name                = "stapp-${var.app}-${var.env}"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_tier            = var.static_webapp_sku_tier
  tags = {
    biz     = var.biz
    env     = var.env
    app     = var.app
    domain  = var.domain
    # owner   = var.owner
  }
}
