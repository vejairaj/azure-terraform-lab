
variable "location" {
  description = "Azure region for all infrastructure resources"
  type        = string
}

variable "resource_group_names" {
  description = "Names of the two resource groups"
  type        = list(string)
}

variable "vnet_names" {
  description = "Names of the two virtual networks"
  type        = list(string)
}

variable "vnet_address_spaces" {
  description = "Address spaces for both virtual networks"
  type        = list(string)
}

variable "subnet_address_prefixes" {
  description = "Subnet address prefixes for both virtual networks"
  type        = list(string)
}

variable "vm_names" {
  description = "Names of the two Linux virtual machines"
  type        = list(string)
}

variable "vm_size" {
  description = "Azure VM size for both virtual machines"
  type        = string
}

variable "admin_username" {
  description = "Administrator username for both virtual machines"
  type        = string
}

variable "admin_password" {
  description = "Administrator password for both virtual machines"
  type        = string
  sensitive   = true
}

variable "create_public_ip" {
  description = "Whether to create public IP addresses"
  type        = bool
  default     = true
}

variable "ssh_source_address" {
  description = "Public IP allowed for SSH access in CIDR notation"
  type        = string
}

