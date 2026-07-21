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
    managed_identities = map(string)
  })
}

############################################################
# Role Assignments
############################################################

# variable "role_assignments" {
#   description = "Azure RBAC assignments for the managed identity."
#   type = map(object({
#     role_definition_name = string
#     scope_type           = string
#   }))
#   default = {}
# }


variable "identity" {

  description = "Identity configuration."
  type = object({
    managed_identities = map(object({}))

    role_assignments = map(object({
      scope_type           = string
      role_definition_name = string
      identity             = string
    }))
  })
}

variable "subscription_id" {
  description = "Azure Subscription ID."
  type        = string
}
