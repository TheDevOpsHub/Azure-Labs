# FD labs CDN with Blob storage

## Architect

- 1 FD -> 1 Storage Account + Blob storage

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)
- Terraform CLI

## Deploy

```bash
cd Azure-Repos\Azure-Labs\Labs\lab08-fd-blob-storage\infra

# Init
terraform init

# Plan deployment for specific environment
terraform plan -var-file="demo.tfvars"

# Apply deployment
terraform apply -var-file="demo.tfvars"
```

## Configure custom domain (optional)

- Go to your DNS setting, configure the domain name: https://learn.microsoft.com/en-us/azure/frontdoor/front-door-custom-domain

## Verify

- To get the test URL from Terraform, run: `terraform output test_url`
- Visit BlobStorage URL: https://<StorageAccountName>.blob.core.windows.net/<BlobStorageName>/sample.txt
- Visit FrontDoor URL: https://<AzureFrontDoorDomain>/<BlobStorageName>/sample.txt (We might wait a few minutes for FrontDoor to be ready after provisioning)

## Reference

- https://learn.microsoft.com/en-us/azure/frontdoor/scenario-storage-blobs
- https://learn.microsoft.com/en-us/azure/frontdoor/integrate-storage-account?source=recommendations
- https://learn.microsoft.com/en-us/azure/frontdoor/standard-premium/how-to-enable-private-link-storage-account
- Create an Azure storage account: https://learn.microsoft.com/en-us/azure/storage/common/storage-account-create?toc=%2Fazure%2Fstorage%2Fblobs%2Ftoc.json&bc=%2Fazure%2Fstorage%2Fblobs%2Fbreadcrumb%2Ftoc.json&tabs=terraform

## Troubleshooting

- TBD
