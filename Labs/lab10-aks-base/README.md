# Bring up AKS cluster

## Architect

- AKS/K8s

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

```
echo "$(terraform output kube_config)" > ./azurek8saz
cat ./azurek8s
export KUBECONFIG=./azurek8s
kubectl get nodes
```

## Deploy apps with sample manifests

```
kubectl apply -f https://raw.githubusercontent.com/Azure-Samples/aks-store-demo/refs/heads/main/aks-store-quickstart.yaml
```

## Verify

## Reference

- https://learn.microsoft.com/en-us/azure/aks/learn/quick-kubernetes-deploy-terraform?pivots=development-environment-azure-cli

## Troubleshooting

- If the VM size or VM image is not allowed in your region, subscription:
  - Check qoutas: https://portal.azure.com/#view/Microsoft_Azure_Capacity/QuotaMenuBlade/~/myQuotas
  - https://azure.microsoft.com/en-us/pricing/details/virtual-machines/series/?cdn=disable
  - Check VM capacity: https://azure.microsoft.com/en-us/pricing/details/virtual-machines/windows/#ddv4-series
