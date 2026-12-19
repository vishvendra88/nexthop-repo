# nexthop-infra

Terraform infrastructure-as-code repository for Azure (`dev`, `test`, and `prod` environments), deployed via Azure DevOps Pipelines.

## Repository Structure

```text
.
├── azure-pipelines.yml                        # Main multi-stage CI/CD pipeline
├── .azure-pipelines/
│   └── templates/
│       ├── install-terraform.yml              # Downloads & SHA-256 verifies Terraform
│       └── terraform-env.yml                  # Reusable Plan & Apply stage template
├── environments/
│   ├── dev/                                   # Dev environment root module
│   ├── test/                                  # Test environment root module
│   └── prod/                                  # Prod environment root module
└── modules/
    ├── rg/                                    # Resource Group
    ├── vnet/                                  # Virtual Network
    ├── subnet/                                # Subnet
    ├── nsg/                                   # Network Security Group & subnet association
    ├── public_ip/                             # Public IP
    └── vm/                                    # Linux Virtual Machine & NIC
```

## Requirements

- **Terraform:** `>= 1.14.0` (pipeline pins `1.14.9`)
- **Provider:** `hashicorp/azurerm ~> 5.16`
- **Azure Auth:** Azure AD / Entra ID RBAC (`use_azuread_auth = true`) for Terraform remote state

## Environments

All environments provision a Resource Group, VNet, Subnet, NSG (inbound TCP `22`, `80`, `443`), Public IP, and a Linux VM in `eastus` using `for_each` resource maps.

| Environment | VNet CIDR | Subnet CIDR | VM Size | State Key |
| --- | --- | --- | --- | --- |
| `dev` | `10.10.0.0/16` | `10.10.1.0/24` | `Standard_B1s` | `dev/terraform.tfstate` |
| `test` | `10.20.0.0/16` | `10.20.1.0/24` | `Standard_B2s` | `test/terraform.tfstate` |
| `prod` | `10.30.0.0/16` | `10.30.1.0/24` | `Standard_D2s_v3` | `prod/terraform.tfstate` |

> **Credentials:** `admin_username` defaults to `azureuser` with `disable_password_authentication = false`. Never commit `admin_password`; supply it via the `TF_VAR_admin_password` environment variable (or `-var`).

## Remote Backend (`azurerm`)

Configured in `environments/{dev,test,prod}/providers.tf` and passed via `-backend-config` in the pipeline:

- **Resource Group:** `ifrastate_1797696127766`
- **Storage Account:** `ifrastate`
- **Container:** `terrafromstate`
- **Authentication:** `use_azuread_auth = true`

## Azure DevOps Pipeline

The pipeline in [azure-pipelines.yml](azure-pipelines.yml) runs on pushes and pull requests to `main` touching `environments/**`, `modules/**`, `azure-pipelines.yml`, or `.azure-pipelines/**`.

### Stages

1. **`Validate`** — `terraform fmt -check -recursive`, plus `init -backend=false` and `validate` for `dev`, `test`, and `prod`.
2. **`Dev_Plan` → `Dev_Apply`**
3. **`Test_Plan` → `Test_Apply`**
4. **`Prod_Plan` → `Prod_Apply`**

- On **pull requests**, `Validate` and all three `Plan` stages run while `Apply` stages are skipped.
- On **`main`**, each `Apply` stage uses a `deployment` job targeting its Azure DevOps Environment and applies the saved plan artifact produced in the corresponding `Plan` stage.
- Authentication uses `AzureCLI@2` with `addSpnToEnvironment: true`, supporting both **OIDC workload identity federation** and **client-secret** service connections.

### Required Azure DevOps Setup

1. **Service Connection**
   - Replace `<YOUR_AZURE_SERVICE_CONNECTION>` in `azure-pipelines.yml` with your ARM service connection name.
   - Assign **Storage Blob Data Contributor** on storage account `ifrastate` (required for `use_azuread_auth = true`) and deployment permissions on the target subscription.
2. **Variable Groups** (*Pipelines → Library*)
   - Create `nexthop-dev`, `nexthop-test`, and `nexthop-prod`.
   - Add a secret variable named `adminPassword` in each group (mapped to `TF_VAR_admin_password`).
3. **Environments & Manual Approvals** (*Pipelines → Environments*)
   - Create `nexthop-dev`, `nexthop-test`, and `nexthop-prod`.
   - Configure **Approvals and checks** on each environment so `Apply` stages pause for manual approval.
4. **Self-Hosted Agent Pool**
   - The pipeline targets pool `Nexthop-agent`. Ensure the `Nexthop` agent is **Online**.
   - Current template scripts assume a **Linux** agent (`bash`, `curl`, `sudo unzip`, `linux_amd64` Terraform binary). If running on Windows, update the scripts in `.azure-pipelines/templates/` and the `Validate` stage to PowerShell.
5. **Cross-Platform Provider Lock Files**
   - `environments/test/.terraform.lock.hcl` and `environments/prod/.terraform.lock.hcl` currently only contain the Windows hash. Before running on a Linux agent, regenerate them with both platforms:
     ```powershell
     terraform -chdir=environments/test providers lock -platform=windows_amd64 -platform=linux_amd64
     terraform -chdir=environments/prod providers lock -platform=windows_amd64 -platform=linux_amd64
     ```

### Security Note

Published `tfplan-<env>` and `tfplan-summary-<env>` pipeline artifacts can contain sensitive values (including `admin_password`). Restrict artifact access and keep pipeline retention short.

## Local Usage

```powershell
# Authenticate to Azure
az login

# Set the VM admin password for the session
$env:TF_VAR_admin_password = "<STRONG_PASSWORD>"

# Initialize, validate, plan, and apply an environment (example: dev)
terraform -chdir=environments/dev init
terraform -chdir=environments/dev validate
terraform -chdir=environments/dev plan -out=dev.tfplan
terraform -chdir=environments/dev apply dev.tfplan
```
