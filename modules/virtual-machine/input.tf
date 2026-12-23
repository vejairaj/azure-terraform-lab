
variable "vm_name" {
  description = "Name of the Linux virtual machine"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the VM will be deployed"
  type        = string
}

variable "vm_size" {
  description = "Azure virtual machine size"
  type        = string
}

variable "admin_username" {
  description = "Linux administrator username"
  type        = string
}

variable "admin_password" {
  description = "Linux administrator password"
  type        = string
  sensitive   = true
}

variable "create_public_ip" {
  description = "Whether to create a public IP"
  type        = bool
}

variable "ssh_source_address" {
  description = "Public IP allowed to access SSH"
  type        = string
}

