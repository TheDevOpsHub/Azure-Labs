location = "westus2"

org  = "demoorg"
app  = "redirector"
env  = "dev"

resource_group_name       = "rg-demo-frontdoor"
front_door_sku_name       = "Standard_AzureFrontDoor"
# Replace with a hostname in a domain you own
front_door_custom_domain  = "redirect.example.com"

tags = {
  project = "redirect"
  owner   = "DevOps"
  env     = "dev"
}

