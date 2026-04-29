# Azure Hub-Spoke Network Lab

Production-grade Hub-Spoke network topology on Azure, fully provisioned with Terraform.
Demonstrates enterprise-standard networking patterns used across Italian and EU cloud providers.

## Architecture

- **Hub VNet**: centralized shared services (Bastion, future firewall)
- **Spoke VNets**: isolated workload environments (Dev, Prod)
- **VNet Peering**: transitive routing through hub
- **NSGs**: subnet-level micro-segmentation
- **Azure Bastion**: secure RDP/SSH without public IPs

## Tech Stack

- Terraform 1.14+
- Azure CLI
- Azure Free Tier compatible

## Project Status

🚧 Work in progress — built as part of cloud infrastructure portfolio.

## Author

Diego Servadio — Cloud & Security Engineering student, Milan
