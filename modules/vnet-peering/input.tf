
variable "peering_name_01" {
  description = "Peering name from VNet 01 to VNet 02"
  type        = string
}

variable "peering_name_02" {
  description = "Peering name from VNet 02 to VNet 01"
  type        = string
}

variable "resource_group_name_01" {
  description = "Resource Group containing VNet 01"
  type        = string
}

variable "resource_group_name_02" {
  description = "Resource Group containing VNet 02"
  type        = string
}

variable "vnet_name_01" {
  description = "Name of VNet 01"
  type        = string
}

variable "vnet_name_02" {
  description = "Name of VNet 02"
  type        = string
}

variable "vnet_id_01" {
  description = "Resource ID of VNet 01"
  type        = string
}

variable "vnet_id_02" {
  description = "Resource ID of VNet 02"
  type        = string
}

