# FD labs with 2 static apps

Terraform using the modular approach

## Lab contains

- Azure Front Door + Custom Domain + Redirect homepage to the current custom domain

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)

## Deploy

```bash
cd Azure-Repos\Azure-Labs\Labs\feature/lab06-fd-home-redirect\infra\environment\dev

# Init
terraform init

# Plan
terraform plan

# Apply
terraform apply
```

## Configure custom domain (optional)

- Go to your DNS setting, configure the domain name: https://learn.microsoft.com/en-us/azure/frontdoor/front-door-custom-domain

## Verify

- Get Azure Front Door domain () from Azure Portal -> Front Door -> Overview
- Visit `<fd_domain>/` to verify it's redirected to `<fd_domain>/app1` app1 is up and running propely
- Visit `<fd_domain>/app1` to verify app1 is up and running propely

## Reference:

- https://learn.microsoft.com/en-us/azure/frontdoor/create-front-door-terraform
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_route
- https://learn.microsoft.com/en-us/azure/frontdoor/front-door-rules-engine?pivots=front-door-standard-premium
- https://github.com/hashicorp/terraform-provider-azurerm/blob/main/examples/cdn/frontdoor/frontdoor-managed-ssl-certificate-with-multiple-custom-domains/main.tf
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_rule
- TF URL Path AZ FD: https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_rule#url_path_condition-1
- AZ FD redirect: https://learn.microsoft.com/en-us/azure/frontdoor/front-door-url-redirect?pivots=front-door-standard-premium

## Troubleshooting

- If your redirect did not work, check: Origin group > Routes > Rule Set
