# Bring up AKS cluster

## Architect

- AKS/K8s
- Custom domain
- Public access

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)
- Terraform CLI

## Bring up infra with Terraform IaC

```bash
cd Azure-Repos\Azure-Labs\Labs\lab10-aks-base\infra

# Init
terraform init -upgrade

# Plan
terraform plan -out main.tfplan -var-file="demo-lab10.tfvars"

# Apply deployment
terraform apply main.tfplan
```

## Connect to the AKS cluster

PS

```powershell
# Create new folder for AKS config
New-Item -ItemType Directory -Path "$HOME\aks" -Force

# Save the kubeconfig output to a file
terraform output -raw kube_config > "$HOME\aks\azurek8saz"

# View the saved kubeconfig content
Get-Content "$HOME\aks\azurek8saz"

# Set the KUBECONFIG environment variable for the current session
$env:KUBECONFIG = "$HOME\aks\azurek8saz"

# Test connection to the AKS cluster
kubectl get nodes
```

Bash

```bash
# Create new folder for AKS config
mkdir ~/aks
echo "$(terraform output kube_config)" > ~/aks/azurek8saz
cat ~/aks/azurek8saz
export KUBECONFIG=~/aks/azurek8saz
kubectl get nodes
```

## Deploy apps with sample manifests

```
kubectl apply -f https://raw.githubusercontent.com/Azure-Samples/aks-store-demo/refs/heads/main/aks-store-quickstart.yaml
```

## Verify deployed apps

```bash
# Check pods
kubectl get pods

# Check service
kubectl get svc

kubectl get service store-front --watch
```

- Once the EXTERNAL-IP address changes from pending to an actual public IP address, collect that IP
- Open a web browser to the EXTERNAL-IP address of your service to see the Azure Store app in action.

## Setup DNS for the AKS apps (Optional)

- If you want to setup and access though the domain, in your DNS setting, add an A record to point to the EXTERNAL-IP above, for example:
  ![domain-setup](./assets/domain-setup.png)

- Result
  ![domain-result](./assets/domain-result.png)

## Reference

- https://learn.microsoft.com/en-us/azure/aks/learn/quick-kubernetes-deploy-terraform?pivots=development-environment-azure-cli

## Troubleshooting

- If the VM size or VM image is not allowed in your region, subscription:
  - Check qoutas: https://portal.azure.com/#view/Microsoft_Azure_Capacity/QuotaMenuBlade/~/myQuotas
  - https://azure.microsoft.com/en-us/pricing/details/virtual-machines/series/?cdn=disable
  - Check VM capacity: https://azure.microsoft.com/en-us/pricing/details/virtual-machines/windows/#ddv4-series
