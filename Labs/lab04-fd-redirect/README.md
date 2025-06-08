# Lab: Front Door with redirect setup

## Overview

In this lab we will setup new Front Door serve as main page and configure redirect rule for it.

## Azure Services

- Azure Front Door

## Provision using terraform

```bash
cd Azure-Labs/Labs/lab04-fd-redirect/infra
terraform init
terraform plan
terraform apply
```

## Setup and verify the custom domain

- Follow: https://learn.microsoft.com/en-us/azure/frontdoor/front-door-custom-domain

## Verify

- Get the `front_door_default_domain` from terraform output
- Visit `<fd_domain>/google` to verify Front Door redirect to google.com
- Visit `<fd_domain>/tiktok` to verify Front Door redirects to tiktok.com
- Visit `<fd_domain>/youtube` to verify Front Door redirects to youtube.com

## Reference

- https://learn.microsoft.com/en-us/azure/frontdoor/create-front-door-terraform
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_route
- https://learn.microsoft.com/en-us/azure/frontdoor/front-door-rules-engine?pivots=front-door-standard-premium
