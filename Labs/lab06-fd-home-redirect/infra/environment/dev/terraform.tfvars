#Common Variables
resource_group_name                 = "rg-lab06-demo-fd-redirect-home"
location                            = "westus2"
env                                 = "dev"
app                                 = "demoapp"
org                                 = "com"
biz                                 = "vn"
domain                              = "it"
# owner                               = ""

static_webapp_sku_tier              = "Free"
front_door_sku_name                 = "Standard_AzureFrontDoor"
# Replace with a hostname in a domain you own
front_door_custom_domain            = "az-demo06.example.com"

# static app
static_webapp01                        = "demoapp-spa01"
