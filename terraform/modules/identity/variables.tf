# terraform/modules/identity/variables.tf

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
# Naming
############################################################

variable "resource_computed_names" {
  description = "Enterprise naming catalogue."

  type = object({
    managed_identity = string
  })
}

############################################################
# Role Assignments
############################################################

variable "role_assignments" {
  description = "Azure RBAC assignments for the managed identity."

  type = map(object({

    role_definition_name = string

    scope = string

  }))

  default = {}
}
