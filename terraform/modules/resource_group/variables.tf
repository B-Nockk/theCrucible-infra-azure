# modules/resource_group/variables.tf

variable "name" {
  description = "Azure Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Standard platform tags"
  type        = map(string)
  default     = {}
}
