# FD labs with 2 static apps

Terraform using the modular approach

## Architect

- 1 FD
- 2 SWA
- In all difference RGs

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)

## Deploy

```bash
cd Azure-Repos\Azure-Labs\Labs\lab07-fd-swa-cross-rg\infra\environment\dev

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
- Visit `<fd_domain>/app1` to verify app1 is up and running propely
- Visit `<fd_domain>/app2` to verify app2 is up and running propely
- Visit `<fd_domain>/google` to verify Front Door redirect to google.com
- Visit `<fd_domain>/google1` to verify Front Door also redirects to google.com
- Visit `<fd_domain>/google2` to verify Front Door also redirects to google.com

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
