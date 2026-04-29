output "vnet_id" {
  description = "ID of the hub virtual network (used for peering)"
  value       = azurerm_virtual_network.hub.id
}

output "vnet_name" {
  description = "Name of the hub virtual network"
  value       = azurerm_virtual_network.hub.name
}

output "vnet_address_space" {
  description = "Address space of the hub virtual network"
  value       = azurerm_virtual_network.hub.address_space
}

output "subnet_bastion_id" {
  description = "ID of the Azure Bastion subnet"
  value       = azurerm_subnet.bastion.id
}

output "subnet_shared_id" {
  description = "ID of the shared services subnet"
  value       = azurerm_subnet.shared.id
}
