
output "resource_group_names" {
  description = "Created Azure Resource Groups"
  value = [
    module.resource_group_01.resource_group_name,
    module.resource_group_02.resource_group_name
  ]
}

output "vnet_names" {
  description = "Created Virtual Networks"
  value = [
    module.vnet_01.vnet_name,
    module.vnet_02.vnet_name
  ]
}

output "vm_names" {
  description = "Created Linux Virtual Machines"
  value = [
    module.vm_01.vm_name,
    module.vm_02.vm_name
  ]
}

output "vm_private_ip_addresses" {
  description = "Private IP addresses of both VMs"
  value = [
    module.vm_01.private_ip_address,
    module.vm_02.private_ip_address
  ]
}

output "vm_public_ip_addresses" {
  description = "Public IP addresses of both VMs"
  value = [
    module.vm_01.public_ip_address,
    module.vm_02.public_ip_address
  ]
}

output "vnet_peering_ids" {
  description = "IDs of both VNet peering connections"
  value = [
    module.vnet_peering.peering_01_id,
    module.vnet_peering.peering_02_id
  ]
}

