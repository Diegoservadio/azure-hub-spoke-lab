# ============================================================================
# Spoke VNet - workload-dedicated network
# ============================================================================

resource "azurerm_virtual_network" "spoke" {
  name                = "vnet-${var.project_name}-${var.spoke_name}-${var.environment}-weu"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space

  tags = var.tags
}

# ----------------------------------------------------------------------------
# Three-tier subnet layout: web / app / db
# Each tier will have its own NSG for micro-segmentation
# ----------------------------------------------------------------------------

resource "azurerm_subnet" "web" {
  name                 = "snet-web-${var.spoke_name}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = [var.subnet_web_cidr]
}

resource "azurerm_subnet" "app" {
  name                 = "snet-app-${var.spoke_name}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = [var.subnet_app_cidr]
}

resource "azurerm_subnet" "db" {
  name                 = "snet-db-${var.spoke_name}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = [var.subnet_db_cidr]
}
