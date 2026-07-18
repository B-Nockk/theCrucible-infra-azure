# terraform/modules/common/variables.tf

variable "project_name" {
  description = "Platform project name"
  type        = string
}

variable "project_owner" {
  description = "Platform owner"
  type        = string
}

variable "project_owner_email" {
  description = "Platform owner email"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  validation {
    condition = contains(
      ["local", "dev", "staging", "prod"],
      var.environment
    )
    error_message = "Environment must be local, dev, staging or prod."

  }

}

variable "region_short" {
  description = "Azure region abbreviation"
  type        = string
}

variable "instance_id" {
  type        = string
  description = "numerical index identifier for resource uniqueness (e.g 001)"
}
