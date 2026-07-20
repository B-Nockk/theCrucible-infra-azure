# terraform/modules/compute/variables.tf
############################################################
# Platform Context
############################################################

variable "resource_group_name" {
  description = "Target resource group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "common_tags" {
  description = "Platform standard tags."
  type        = map(string)
}

############################################################
# Network
############################################################

variable "subnet_ids" {
  description = "Subnet IDs keyed by subnet name."
  type        = map(string)
}

############################################################
# Compute
############################################################

variable "compute" {
  description = "Enterprise compute configuration."
  type = object({
    instances = map(object({
      vm_size               = string
      admin_username        = string
      subnet                = string
      private_ip_allocation = string
      enable_public_ip      = bool
    }))
  })
}
############################################################
# Naming & identity
############################################################

variable "resource_computed_names" {
  description = "Enterprise naming catalogue."
  type = object({
    linux_virtual_machines = map(string)
    network_interfaces     = map(string)
    public_ips             = map(string)
  })
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key."
  type        = string
}

variable "managed_identity_ids" {
  description = "Managed Identity IDs."
  type        = map(string)
}
