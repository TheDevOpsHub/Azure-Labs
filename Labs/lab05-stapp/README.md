# Lab: Front Door with redirect setup

## Overview

In this lab we will setup and practice Azure Static web apps

## Azure Services

- Azure Static web apps

## Provision infra using terraform

```bash
cd Azure-Labs/Labs/lab5-stapp/infra

terraform init
terraform plan -var-file="demo-infra.tfvars"
terraform apply -var-file="demo-infra.tfvars"
```

## Reference

- https://learn.microsoft.com/en-us/azure/static-web-apps/get-started-portal?tabs=vanilla-javascript&pivots=github
- Static Web App documentation: https://learn.microsoft.com/en-us/azure/static-web-apps/
- https://learn.microsoft.com/en-us/azure/static-web-apps/getting-started?tabs=vanilla-javascript
- Sample source: https://github.com/staticwebdev
  - ReactJS: https://learn.microsoft.com/en-us/azure/static-web-apps/getting-started?tabs=react

