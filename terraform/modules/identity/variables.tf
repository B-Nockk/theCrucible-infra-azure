# terraform/modules/identity/variables.tf

variable "resource_group_name" {
  description = "Target resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "common_tags" {
  description = "Platform tags"
  type        = map(string)
}

variable "resource_computed_names" {
  description = "Enterprise naming catalogue"
  type = object({
    managed_identity = string
  })
}
