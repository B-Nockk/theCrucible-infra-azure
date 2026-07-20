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
  description = "Compute configuration."

  type = object({
    instances = map(object({

      subnet                = string
      private_ip_allocation = string
    }))
  })
}

############################################################
# Naming
############################################################

variable "resource_computed_names" {
  description = "Enterprise naming catalogue."
  type = object({
    network_interfaces = map(string)
  })
}
