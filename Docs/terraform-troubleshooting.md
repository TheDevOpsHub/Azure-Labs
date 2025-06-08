# Troubleshooting tips when using Terrraform

1. Error: Error acquiring the state lock
Error:
│ Error: Error acquiring the state lock
│
│ Error message: state blob is already locked
│ blob metadata "terraformlockid" was empty
Resolution:
- Go to Azure portal > Container > Key > try to break the lease