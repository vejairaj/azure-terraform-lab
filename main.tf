
# --------------------------------------------------
# Resource Group 01
# --------------------------------------------------

module "resource_group_01" {
  source = "./modules/resource-group"

  resource_group_name = var.resource_group_names[0]
  location            = var.location
}

# --------------------------------------------------
# Resource Group 02
# --------------------------------------------------

module "resource_group_02" {
  source = "./modules/resource-group"

  resource_group_name = var.resource_group_names[1]
  location            = var.location
}

# --------------------------------------------------
# Virtual Network 01
# --------------------------------------------------

module "vnet_01" {
  source = "./modules/virtual-network"

  vnet_name             = var.vnet_names[0]
  location              = var.location
  resource_group_name   = module.resource_group_01.resource_group_name
  address_space         = var.vnet_address_spaces[0]
  subnet_address_prefix = var.subnet_address_prefixes[0]
}

# --------------------------------------------------
# Virtual Network 02
# --------------------------------------------------

module "vnet_02" {
  source = "./modules/virtual-network"

  vnet_name             = var.vnet_names[1]
  location              = var.location
  resource_group_name   = module.resource_group_02.resource_group_name
  address_space         = var.vnet_address_spaces[1]
  subnet_address_prefix = var.subnet_address_prefixes[1]
}

# --------------------------------------------------
# Virtual Machine 01
# --------------------------------------------------

module "vm_01" {
  source = "./modules/virtual-machine"

  vm_name             = var.vm_names[0]
  location            = var.location
  resource_group_name = module.resource_group_01.resource_group_name
  subnet_id           = module.vnet_01.subnet_id

  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password

  create_public_ip   = var.create_public_ip
  ssh_source_address = var.ssh_source_address
}

# --------------------------------------------------
# Virtual Machine 02
# --------------------------------------------------

module "vm_02" {
  source = "./modules/virtual-machine"

  vm_name             = var.vm_names[1]
  location            = var.location
  resource_group_name = module.resource_group_02.resource_group_name
  subnet_id           = module.vnet_02.subnet_id

  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password

  create_public_ip   = var.create_public_ip
  ssh_source_address = var.ssh_source_address
}

# --------------------------------------------------
# Bidirectional VNet Peering
# --------------------------------------------------

module "vnet_peering" {
  source = "./modules/vnet-peering"

  peering_name_01 = "vnet-01-to-vnet-02"
  peering_name_02 = "vnet-02-to-vnet-01"

  resource_group_name_01 = module.resource_group_01.resource_group_name
  resource_group_name_02 = module.resource_group_02.resource_group_name

  vnet_name_01 = module.vnet_01.vnet_name
  vnet_name_02 = module.vnet_02.vnet_name

  vnet_id_01 = module.vnet_01.vnet_id
  vnet_id_02 = module.vnet_02.vnet_id
}

