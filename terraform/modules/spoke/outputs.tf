output "vnet_id" {
  description = "ID of the spoke virtual network (used for peering)"
  value       = azurerm_virtual_network.spoke.id
}

output "vnet_name" {
  description = "Name of the spoke virtual network"
  value       = azurerm_virtual_network.spoke.name
}

output "subnet_web_id" {
  description = "ID of the web tier subnet"
  value       = azurerm_subnet.web.id
}

output "subnet_app_id" {
  description = "ID of the app tier subnet"
  value       = azurerm_subnet.app.id
}

output "subnet_db_id" {
  description = "ID of the database tier subnet"
  value       = azurerm_subnet.db.id
}
