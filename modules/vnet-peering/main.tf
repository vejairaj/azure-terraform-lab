
# VNet 01 to VNet 02
resource "azurerm_virtual_network_peering" "vnet_01_to_02" {
  name                      = var.peering_name_01
  resource_group_name       = var.resource_group_name_01
  virtual_network_name      = var.vnet_name_01
  remote_virtual_network_id = var.vnet_id_02

  allow_virtual_network_access = true
}

# VNet 02 to VNet 01
resource "azurerm_virtual_network_peering" "vnet_02_to_01" {
  name                      = var.peering_name_02
  resource_group_name       = var.resource_group_name_02
  virtual_network_name      = var.vnet_name_02
  remote_virtual_network_id = var.vnet_id_01

  allow_virtual_network_access = true
}

