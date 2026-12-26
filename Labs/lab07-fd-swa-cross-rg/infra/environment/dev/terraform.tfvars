#Common Variables
resource_group_name_fd                 = "rg-lab07-demoapp-fd-dev"
resource_group_name_app1               = "rg-lab07-demoapp-app1-dev"
resource_group_name_app2               = "rg-lab07-demoapp-app2-dev"

location                            = "westus2"
env                                 = "dev"
app                                 = "demoapplab07"
org                                 = "com"
biz                                 = "vn"
domain                              = "it"
# owner                               = ""

static_webapp_sku_tier              = "Free"
front_door_sku_name                 = "Standard_AzureFrontDoor"
# Replace with a hostname in a domain you own
front_door_custom_domain            = "az-demo07.example.com"

# static app
static_webapp01                        = "demoapp-spa01"
static_webapp02                        = "demoapp-spa02"
