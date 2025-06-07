subscription_id = "66aeee4f-bfd2-4241-a979-0165835fc346"

environment         = "dev"
location           = "eastus2"
resource_group_name = "rg-frontdoor-dev"
frontdoor_name     = "fd-multiapp-dev"
app1_name          = "swa-app1-dev"
app2_name          = "swa-app2-dev"

tags = {
  Environment = "Development"
  Project     = "FrontDoor-MultiApp"
  Owner       = "DevTeam"
  CostCenter  = "Development"
}
