# Create a Linux VM

## Architect

- VNet + Linux VM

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
terraform plan -out main.tfplan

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

TBD
