\# Azure Hub-Spoke Network Lab



> \[🇬🇧 English](README.md) | 🇮🇹 Italiano



Topologia di rete Hub-Spoke production-grade su Microsoft Azure, interamente provisionata con Terraform.

Implementa pattern di networking enterprise standard e micro-segmentazione di sicurezza a 3 livelli.



!\[Architettura](diagrams/architecture.svg)



\---



\## Perché questo progetto



L'architettura Hub-Spoke è il modello di rete di riferimento per i deployment Azure enterprise — utilizzato da praticamente tutti i provider cloud italiani ed europei (Aruba, Fastweb, Equinix, Claranet, NTT DATA). Questo lab implementa il pattern end-to-end con i controlli di sicurezza, scritto interamente come moduli Terraform riutilizzabili.



L'obiettivo: costruire un portfolio piece che dimostri competenze cloud reali — non un tutorial copia-incolla.



\## Panoramica architettura



| Componente | Address space | Scopo |

|-----------|---------------|---------|

| \*\*Hub VNet\*\* | `10.0.0.0/16` | Servizi condivisi centralizzati e futura connettività ibrida |

| \*\*Spoke VNet\*\* | `10.1.0.0/16` | Rete workload isolata con layout subnet 3-tier |

| \*\*VNet Peering\*\* | bidirezionale | Routing Hub ↔ Spoke con gateway transit abilitato |

| \*\*NSG\*\* | per tier | Micro-segmentazione: web → app → db |



\### Subnet Hub VNet



\- `AzureBastionSubnet` (`10.0.1.0/26`) — nome riservato per il servizio Azure Bastion

\- `GatewaySubnet` (`10.0.2.0/27`) — nome riservato per VPN/ExpressRoute Gateway (allocato proattivamente per futura connettività ibrida)

\- `snet-shared-services` (`10.0.10.0/24`) — DNS, monitoring, jump host



\### Subnet Spoke VNet (pattern 3-tier)



\- `snet-web-workload` (`10.1.1.0/24`) — NSG: HTTPS da Internet, SSH solo da Bastion

\- `snet-app-workload` (`10.1.2.0/24`) — NSG: porta applicativa (8080) solo dal web tier; deny esplicito da Internet

\- `snet-db-workload` (`10.1.3.0/24`) — NSG: porta DB (5432) solo dall'app tier; deny esplicito da Internet E dal web tier (defense in depth)



\## Stack tecnologico



\- \*\*Terraform\*\* `>= 1.14`

\- \*\*azurerm provider\*\* `\~> 4.0`

\- \*\*Azure CLI\*\* per autenticazione

\- Compatibile con Azure \*\*Free Tier\*\*



\## Struttura progetto

azure-hub-spoke-lab/

├── terraform/

│   ├── modules/

│   │   ├── hub/              # Modulo riutilizzabile hub VNet

│   │   └── spoke/            # Modulo riutilizzabile spoke VNet + NSG

│   └── environments/

│       └── dev/              # Composizione ambiente dev

├── diagrams/

│   └── architecture.svg      # Diagramma architettura

└── docs/                     # Architecture Decision Records



\## Avvio rapido



\### Prerequisiti



\- Sottoscrizione Azure (Free Tier sufficiente)

\- Azure CLI autenticata (`az login`)

\- Terraform 1.14+



\### Deploy



```bash

cd terraform/environments/dev

cp terraform.tfvars.example terraform.tfvars

\# Modifica terraform.tfvars con il tuo subscription\_id



terraform init

terraform plan

terraform apply

```



\### Distruzione risorse



```bash

terraform destroy

```



\## Decisioni di design



\*\*Perché moduli separati `hub` e `spoke`?\*\*

L'hub è unico per ambiente; gli spoke sono replicabili. Mantenerli come moduli distinti permette di avere più spoke (dev, prod, staging) che condividono lo stesso hub senza duplicare codice.



\*\*Perché il peering è definito nell'environment, non nei moduli?\*\*

Il peering crea una dipendenza tra due moduli. Definirlo a livello di environment mantiene entrambi i moduli `hub` e `spoke` indipendenti e riutilizzabili.



\*\*Perché la regola esplicita `Deny-From-WebTier` sulla NSG del DB?\*\*

Defense in depth. Anche se le subnet web e db nello spoke sono nella stessa VNet (e non c'è peering tra di loro), una regola di deny esplicita garantisce che il DB resti irraggiungibile dal web tier anche se un cambiamento futuro introducesse accidentalmente del routing. La regola serve anche come documentazione di audit.



\*\*Perché viene creata la `GatewaySubnet` senza un gateway effettivo?\*\*

Pre-allocare le subnet riservate è una best practice — aggiungere il gateway dopo non richiede modifiche alla VNet. Il CIDR è dimensionato a `/27` (32 indirizzi) seguendo le linee guida Microsoft.



\## Competenze dimostrate



\- Networking Azure: VNet, subnet, peering, NSG, address space planning

\- Convenzioni di naming Cloud Adoption Framework

\- Terraform: moduli, variabili, output, dependency graph

\- Architettura di sicurezza 3-tier e micro-segmentazione

\- Pattern defense in depth

\- Best practice Infrastructure as Code: gestione state, secrets, riutilizzabilità moduli



\## Roadmap



\- \[ ] Aggiungere un secondo spoke (ambiente production)

\- \[ ] Deployare Azure Bastion nella subnet già predisposta

\- \[ ] Aggiungere workload VM (tier web, app, db)

\- \[ ] Migrare lo state su backend remoto (Azure Storage con state locking)

\- \[ ] Aggiungere GitHub Actions per `terraform fmt` / `validate` / `plan` su PR

\- \[ ] Sostituire il peering semplice con Azure Firewall per routing transitivo



\## Autore



\*\*Diego Servadio\*\*

Studente Cloud \& Security Engineering — ITS Tech Talent Factory, Milano

\[LinkedIn](https://www.linkedin.com/in/your-handle) — \[GitHub](https://github.com/your-handle)

