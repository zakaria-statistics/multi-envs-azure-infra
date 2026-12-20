# Azure VM in two environments, with Terraform

One Terraform configuration that creates a network and a Linux VM running NGINX. Dev and prod use the same code with different settings.

```
 envs/dev.tfvars ──┐
                   ├──► main.tf ──► modules/network ──► VNet, subnet, NSG, public IP, NIC
 envs/prod.tfvars ─┘        │                                                   │
                            └─────► modules/compute ──► Ubuntu VM ◄─────────────┘
                                                        installs NGINX at first boot
```

| | dev | prod |
|---|---|---|
| VM size | `Standard_B1s` | `Standard_B2s` |
| Disk | 32 GB | 64 GB |
| Open ports | 22 | 22, 80, 443 |
| Network | `10.42.0.0/16` | `10.50.0.0/16` |

## Run it

You need Terraform 1.6 or later, an existing resource group, and an SSH public key saved as `id_ed25519.pub` in this folder. Put the Azure credentials, `resource_group` and `location` in `terraform.tfvars`, which Git ignores.

```bash
terraform init
terraform plan  -var-file=envs/dev.tfvars
terraform apply -var-file=envs/dev.tfvars
```

Remove everything with `terraform destroy -var-file=envs/dev.tfvars`.

## Limits

- State is local, so dev and prod need separate workspaces or folders. [azure-policies](https://github.com/zakaria-statistics/azure-policies) shows remote state.
- SSH is open to any address. Restrict `source_address_prefix` before real use.
