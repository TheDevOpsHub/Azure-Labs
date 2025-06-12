resource "azurerm_resource_group" "rg" {
  name     = var.name
  location = var.location

  tags = {
    biz    = var.biz
    env    = var.env
    app    = var.app
    domain = var.domain
    # owner  = var.owner
  }
}
