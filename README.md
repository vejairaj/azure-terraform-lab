# Azure Infrastructure Provisioning using Terraform

## Project Overview

This project provisions two Azure Resource Groups, Virtual Networks, Linux Virtual Machines, Public IPs, Network Interfaces, and bidirectional VNet Peering using Terraform.

It demonstrates reusable Terraform modules, input variables, outputs, conditional expressions, resource dependencies, and Azure provider authentication.

## Architecture

```text
                    Azure Subscription
                           |
                    Azure Region
                       West US 3
                           |
             +-------------+-------------+
             |                           |
        Resource Group 01           Resource Group 02
             |                           |
          VNet 01                     VNet 02
       10.0.0.0/16                 10.1.0.0/16
             |                           |
       Subnet 01                     Subnet 02
       10.0.1.0/24                 10.1.1.0/24
             |                           |
       Network Interface           Network Interface
             |                           |
       Public IP 01                 Public IP 02
             |                           |
       Linux VM 01                  Linux VM 02
             |                           |
          NSG 01                      NSG 02

             VNet Peering (Bidirectional)
          VNet 01 <----------------> VNet 02
```

## Infrastructure Components

| Azure Resource | Quantity |
|---|---:|
| Resource Groups | 2 |
| Virtual Networks | 2 |
| Subnets | 2 |
| Linux Virtual Machines | 2 |
| Public IP Addresses | 2 |
| Network Interfaces | 2 |
| Network Security Groups | 2 |
| VNet Peering Connections | 2 |

**Configuration:**
- Region: West US 3
- VM Size: Standard_D2s_v4
- Operating System: Ubuntu 22.04 LTS
- Network Connectivity: Bidirectional VNet Peering
- SSH Access: Restricted to the specified public source IP

## Project Structure

```text
azure-terraform-lab/
│
├── provider.tf
├── main.tf
├── input.tf
├── output.tf
├── terraform.tfvars
│
└── modules/
    ├── resource-group/
    │   ├── main.tf
    │   ├── input.tf
    │   └── output.tf
    │
    ├── virtual-network/
    │   ├── main.tf
    │   ├── input.tf
    │   └── output.tf
    │
    ├── virtual-machine/
    │   ├── main.tf
    │   ├── input.tf
    │   └── output.tf
    │
    └── vnet-peering/
        ├── main.tf
        ├── input.tf
        └── output.tf
```

## File Responsibilities

| File | Responsibility |
|---|---|
| `provider.tf` | Configures Terraform version, AzureRM provider and provider authentication. |
| `main.tf` | Calls reusable modules and connects all infrastructure components. |
| `input.tf` | Defines root-level input variables and their data types. |
| `output.tf` | Exposes deployed resource names, IDs and IP addresses. |
| `terraform.tfvars` | Supplies infrastructure configuration values. |
| `modules/resource-group/main.tf` | Creates an Azure Resource Group. |
| `modules/resource-group/input.tf` | Defines Resource Group module inputs. |
| `modules/resource-group/output.tf` | Exposes Resource Group name and ID. |
| `modules/virtual-network/main.tf` | Creates a Virtual Network and subnet. |
| `modules/virtual-network/input.tf` | Defines Virtual Network module inputs. |
| `modules/virtual-network/output.tf` | Exposes VNet name, VNet ID and subnet ID. |
| `modules/virtual-machine/main.tf` | Creates Linux VM, NIC, Public IP and NSG configuration. |
| `modules/virtual-machine/input.tf` | Defines VM module inputs. |
| `modules/virtual-machine/output.tf` | Exposes VM details and IP addresses. |
| `modules/vnet-peering/main.tf` | Creates bidirectional VNet peering connections. |
| `modules/vnet-peering/input.tf` | Defines peering module inputs. |
| `modules/vnet-peering/output.tf` | Exposes both peering resource IDs. |

## Prerequisites

Install the following tools:

- [Terraform](https://developer.hashicorp.com/terraform/install)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)
- An active Azure subscription.

## Deployment Instructions

### 1. Clone the repository

```bash
git clone <YOUR_REPOSITORY_URL>
cd azure-terraform-lab
```

### 2. Authenticate with Azure

```bash
az login
```

### 3. Configure environment variables

Provide your Azure Subscription ID:

```bash
export ARM_SUBSCRIPTION_ID="YOUR_SUBSCRIPTION_ID"
```

Provide the VM administrator password:

```bash
export TF_VAR_admin_password="YOUR_VM_PASSWORD"
```

Automatically identify your current public IP for SSH access:

```bash
export TF_VAR_ssh_source_address="$(curl -s https://api.ipify.org)/32"
```

These values are supplied at execution time and are not hardcoded in Terraform configuration files.

### 4. Initialize Terraform

```bash
terraform init
```

### 5. Format Terraform files

```bash
terraform fmt -recursive
```

### 6. Validate configuration

```bash
terraform validate
```

### 7. Review deployment plan

```bash
terraform plan
```

Review the proposed infrastructure changes before proceeding.

### 8. Deploy infrastructure

```bash
terraform apply
```

Review and confirm the deployment when Terraform prompts for approval.

### 9. Display deployment outputs

```bash
terraform output
```

The outputs include Resource Group names, VNet names, VM names, private IP addresses, public IP addresses and VNet peering IDs.

## SSH Connectivity

Retrieve the VM public IP addresses:

```bash
terraform output vm_public_ip_addresses
```

Connect to the first VM:

```bash
ssh azureadmin@<VM_01_PUBLIC_IP>
```

Connect to the second VM:

```bash
ssh azureadmin@<VM_02_PUBLIC_IP>
```

SSH access is restricted by the NSG to the public IP configured through `TF_VAR_ssh_source_address`.

## Infrastructure Verification

Verify the Resource Groups:

```bash
az group list --query "[?starts_with(name, 'rg-vnet-')].name" -o table
```

Verify Virtual Networks:

```bash
az network vnet list -o table
```

Verify Virtual Machines:

```bash
az vm list -d -o table
```

Verify VNet Peering:

```bash
az network vnet peering list \
  --resource-group rg-vnet-01 \
  --vnet-name vnet-01 \
  -o table
```

```bash
az network vnet peering list \
  --resource-group rg-vnet-02 \
  --vnet-name vnet-02 \
  -o table
```

Both peering connections should report a connected state.

## Infrastructure Cleanup

To remove the infrastructure created by this project:

```bash
terraform destroy
```

Review the proposed deletions and confirm only when you intend to remove the infrastructure.

## Security Considerations

- Azure Subscription ID is supplied through `ARM_SUBSCRIPTION_ID`.
- VM administrator password is supplied through `TF_VAR_admin_password`.
- Password variable is marked as sensitive.
- SSH access is restricted to the configured source IP.
- Sensitive values must never be committed to Git.
- Terraform state files can contain sensitive information and must be protected.

---

**Technology Stack:** Azure | Terraform | AzureRM Provider | Linux | Azure CLI | HCL
