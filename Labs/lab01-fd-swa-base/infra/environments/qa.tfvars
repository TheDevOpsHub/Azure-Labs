environment         = "qa"
location           = "East US"
resource_group_name = "rg-frontdoor-qa"
frontdoor_name     = "fd-multiapp-qa"
app1_name          = "swa-app1-qa"
app2_name          = "swa-app2-qa"

tags = {
  Environment = "QA"
  Project     = "FrontDoor-MultiApp"
  Owner       = "QATeam"
  CostCenter  = "Testing"
}
