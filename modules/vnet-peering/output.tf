
output "peering_01_id" {
  description = "VNet 01 to VNet 02 peering ID"
  value       = azurerm_virtual_network_peering.vnet_01_to_02.id
}

output "peering_02_id" {
  description = "VNet 02 to VNet 01 peering ID"
  value       = azurerm_virtual_network_peering.vnet_02_to_01.id
}

