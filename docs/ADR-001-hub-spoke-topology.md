# ADR-001: Hub-Spoke topology over flat VNet

**Status:** Accepted
**Date:** 2026-04-29
**Author:** Diego Servadio

## Context

The lab needs a network architecture that:

1. Demonstrates enterprise-grade Azure networking patterns recognized by hiring managers in the Italian and EU cloud market
2. Supports independent workloads (dev, staging, prod) without coupling them
3. Centralizes shared services (Bastion, future firewall, future VPN gateway) for cost and operational efficiency
4. Allows incremental growth without redesign
5. Stays within Azure Free Tier constraints during development

## Considered options

### Option 1: Single flat VNet

- Simplest possible setup
- No workload isolation — a security incident in one app affects the whole network
- No clear separation of shared services from workloads
- Does not reflect any real enterprise pattern, low CV/portfolio value
- Address space exhaustion risk as the lab grows

### Option 2: Independent VNets per workload (no hub)

- Strong workload isolation
- Shared services (Bastion, monitoring) must be duplicated per VNet, cost and operational overhead
- No centralized point for hybrid connectivity (VPN/ExpressRoute)
- Mesh peering between many VNets becomes unmanageable

### Option 3: Hub-Spoke topology (chosen)

- Industry-standard pattern documented in Microsoft Cloud Adoption Framework
- Centralized shared services in the hub, isolated workloads in spokes
- Single entry point for hybrid connectivity (future VPN/ExpressRoute in `GatewaySubnet`)
- Linear scaling: adding a spoke is a Terraform module call, not a redesign
- Recognized by hiring managers at Aruba, Fastweb, Equinix, Claranet, NTT DATA
- VNet peering is non-transitive — spoke-to-spoke communication requires Azure Firewall or NVA in the hub (acceptable trade-off, often a deliberate security feature)

## Decision

Adopt **Hub-Spoke topology** with one hub and one initial spoke.

- **Hub VNet** (`10.0.0.0/16`) — shared services, Bastion subnet, gateway subnet pre-allocated
- **Spoke VNet** (`10.1.0.0/16`) — first workload spoke with 3-tier subnet layout
- **Bidirectional VNet peering** with `allow_gateway_transit` enabled on hub side (to support future VPN gateway sharing) and disabled on spoke side
- Address space pre-allocated to support future spokes (`10.2.0.0/16`, `10.3.0.0/16`, ...) without overlap

## Consequences

**Positive:**

- Clean separation of concerns: hub handles connectivity, spokes handle workloads
- New environments (staging, prod) can be added by instantiating the spoke module with different CIDRs
- Hybrid connectivity can be added later by deploying a VPN Gateway in the hub `GatewaySubnet` — no changes to spokes required
- Demonstrates familiarity with Microsoft CAF patterns

**Negative / Trade-offs:**

- Spoke-to-spoke communication requires extra infrastructure (Azure Firewall ~300 USD/month, or a small NVA). Out of scope for this lab; documented as a known limitation.
- Hub VNet is a single point of failure for cross-spoke and hybrid traffic. In production, this is mitigated by deploying redundant firewalls/gateways. Acceptable for a lab environment.

## References

- Microsoft Cloud Adoption Framework — Hub-Spoke network topology
- Azure Architecture Center — Hub-spoke reference architecture