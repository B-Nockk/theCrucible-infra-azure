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

variable "subnet_id" {
  description = "Target subnet for the VM."
  type        = string
}

############################################################
# Identity
############################################################

variable "managed_identity_id" {
  description = "User Assigned Managed Identity."
  type        = string
}

############################################################
# Naming
############################################################

variable "resource_computed_names" {
  description = "Enterprise naming catalogue."

  type = object({
    linux_virtual_machine = string
    network_interface     = string
    public_ip             = string
  })
}
