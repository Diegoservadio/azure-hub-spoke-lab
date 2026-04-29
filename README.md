\# Azure Hub-Spoke Network Lab



> 🇬🇧 English | \[🇮🇹 Italiano](README.it.md)



Production-grade Hub-Spoke network topology on Microsoft Azure, fully provisioned with Terraform.

Demonstrates enterprise-standard networking patterns and 3-tier security micro-segmentation.



!\[Architecture](diagrams/architecture.svg)



\---



\## Why this project



Hub-Spoke is the reference network topology for enterprise Azure deployments — used by virtually every Italian and EU cloud provider (Aruba, Fastweb, Equinix, Claranet, NTT DATA). This lab implements the pattern end-to-end with security controls, written entirely as reusable Terraform modules.



The goal: build a portfolio piece that showcases real cloud infrastructure skills — not a copy-paste tutorial.



\## Architecture overview



| Component | Address space | Purpose |

|-----------|---------------|---------|

| \*\*Hub VNet\*\* | `10.0.0.0/16` | Centralized shared services and future hybrid connectivity |

| \*\*Spoke VNet\*\* | `10.1.0.0/16` | Isolated workload network with 3-tier subnet layout |

| \*\*VNet Peering\*\* | bidirectional | Hub ↔ Spoke routing with gateway transit enabled |

| \*\*NSGs\*\* | per-tier | Micro-segmentation: web → app → db |



\### Hub VNet subnets



\- `AzureBastionSubnet` (`10.0.1.0/26`) — reserved name for Azure Bastion service

\- `GatewaySubnet` (`10.0.2.0/27`) — reserved name for VPN/ExpressRoute Gateway (proactively allocated for future hybrid connectivity)

\- `snet-shared-services` (`10.0.10.0/24`) — DNS, monitoring, jump hosts



\### Spoke VNet subnets (3-tier pattern)



\- `snet-web-workload` (`10.1.1.0/24`) — NSG allows HTTPS from Internet, SSH from Bastion only

\- `snet-app-workload` (`10.1.2.0/24`) — NSG allows app port (8080) only from web tier; explicit deny from Internet

\- `snet-db-workload` (`10.1.3.0/24`) — NSG allows DB port (5432) only from app tier; explicit deny from Internet AND web tier (defense in depth)



\## Tech stack



\- \*\*Terraform\*\* `>= 1.14`

\- \*\*azurerm provider\*\* `\~> 4.0`

\- \*\*Azure CLI\*\* for authentication

\- Compatible with Azure \*\*Free Tier\*\*



\## Project structure

azure-hub-spoke-lab/

├── terraform/

│   ├── modules/

│   │   ├── hub/              # Reusable hub VNet module

│   │   └── spoke/            # Reusable spoke VNet + NSGs module

│   └── environments/

│       └── dev/              # Dev environment composition

├── diagrams/

│   └── architecture.svg      # Architecture diagram

└── docs/                     # Architecture decision records



\## Quick start



\### Prerequisites



\- Azure subscription (Free Tier works)

\- Azure CLI authenticated (`az login`)

\- Terraform 1.14+



\### Deploy



```bash

cd terraform/environments/dev

cp terraform.tfvars.example terraform.tfvars

\# Edit terraform.tfvars with your subscription\_id



terraform init

terraform plan

terraform apply

```



\### Destroy



```bash

terraform destroy

```



\## Design decisions



\*\*Why separate `hub` and `spoke` modules?\*\*

The hub is unique per environment; spokes are repeatable. Keeping them as distinct modules allows multiple spokes (dev, prod, staging) to share the same hub without code duplication.



\*\*Why is peering defined in the environment, not in the modules?\*\*

Peering creates a dependency between two modules. Defining it at the environment level keeps both `hub` and `spoke` modules independent and reusable.



\*\*Why explicit `Deny-From-WebTier` on the DB NSG?\*\*

Defense in depth. Even though spoke web and db subnets are within the same VNet (no peering between tiers), an explicit deny rule ensures the DB stays unreachable from the web tier even if a future change accidentally introduced routing. The rule also serves as audit documentation.



\*\*Why is `GatewaySubnet` created without an actual gateway?\*\*

Pre-allocating reserved subnets is best practice — adding the gateway later requires no VNet changes. CIDR is sized at `/27` (32 addresses) per Microsoft sizing guidance.



\## Skills demonstrated



\- Azure networking: VNets, subnets, peering, NSGs, address space planning

\- Cloud Adoption Framework naming conventions

\- Terraform: modules, variables, outputs, dependency graph

\- 3-tier security architecture and micro-segmentation

\- Defense in depth design pattern

\- Infrastructure as Code best practices: state management, secrets handling, module reusability



\## Roadmap



\- \[ ] Add a second spoke (production environment)

\- \[ ] Deploy Azure Bastion in the existing Bastion subnet

\- \[ ] Add VM workloads (web, app, db tiers)

\- \[ ] Migrate state to a remote backend (Azure Storage with state locking)

\- \[ ] Add GitHub Actions for `terraform fmt` / `validate` / `plan` on PR

\- \[ ] Replace simple peering with Azure Firewall for transitive routing



\## Author



\*\*Diego Servadio\*\*

Cloud \& Security Engineering student — ITS Tech Talent Factory, Milan

\[LinkedIn](https://www.linkedin.com/in/your-handle) — \[GitHub](https://github.com/your-handle)

