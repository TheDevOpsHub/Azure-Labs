## Running on CloudShell


```
## Initialize
terraform init -backend-config=config.dev.tfbackend

## Plan
terraform plan -var-file=environments/dev.tfvars -var="client_id=$ARM_CLIENT_ID" -var="tenant_id=$ARM_TENANT_ID" -var="client_secret=$ARM_CLIENT_S
ECRET"

## Apply
terraform apply -var-file=environments/dev.tfvars -var="client_id=$ARM_CLIENT_ID" -var="tenant_id=$ARM_TENANT_ID" -var="client_secret=$ARM_CLIENT_S
ECRET"
```