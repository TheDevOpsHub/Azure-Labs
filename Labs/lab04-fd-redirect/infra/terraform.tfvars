location = "westus2"

org  = "demoorg"
app  = "redirector"
env  = "dev"

resource_group_name       = "rg-demo-frontdoor"
front_door_sku_name       = "Standard_AzureFrontDoor"
front_door_custom_domain  = "redirect.thedevopshub.org"

tags = {
  project = "redirect"
  owner   = "DevOps"
  env     = "dev"
}

