# ============================================================================
# Resource Group - logical container for all dev environment resources
# ============================================================================

resource "azurerm_resource_group" "main" {
  name     = "rg-${var.project_name}-${var.environment}-weu"
  location = var.location

  tags = var.tags
}

# ============================================================================
# Hub VNet - shared networking infrastructure
# ============================================================================

module "hub" {
  source = "../../modules/hub"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  project_name        = var.project_name
  environment         = var.environment

  tags = var.tags
}

# ============================================================================
# Spoke VNet - workload network (dev environment)
# ============================================================================

module "spoke_workload" {
  source = "../../modules/spoke"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  project_name        = var.project_name
  environment         = var.environment
  spoke_name          = "workload"

  vnet_address_space = ["10.1.0.0/16"]
  subnet_web_cidr    = "10.1.1.0/24"
  subnet_app_cidr    = "10.1.2.0/24"
  subnet_db_cidr     = "10.1.3.0/24"

  tags = var.tags
}

# ============================================================================
# VNet Peering - bidirectional Hub <-> Spoke connection
# ============================================================================

# Hub -> Spoke direction
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                      = "peer-hub-to-workload"
  resource_group_name       = azurerm_resource_group.main.name
  virtual_network_name      = module.hub.vnet_name
  remote_virtual_network_id = module.spoke_workload.vnet_id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = true
  use_remote_gateways          = false
}

# Spoke -> Hub direction
resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name                      = "peer-workload-to-hub"
  resource_group_name       = azurerm_resource_group.main.name
  virtual_network_name      = module.spoke_workload.vnet_name
  remote_virtual_network_id = module.hub.vnet_id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = false
  use_remote_gateways          = false
}
