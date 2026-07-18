# terraform/environments/dev/variables.tf

# ============================== ==============================
# 1. Common Variables
# ============================== ==============================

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

# ============================== ==============================
# 2. Server Variables
# ============================== ==============================

variable "region_short" {
  type        = string
  description = "regional shorthand notation for deployment (e.g eus for East US)"
}

# ============================== ==============================
# 3. Environment Variables
# ============================== ==============================

variable "environment" {
  type        = string
  description = "active operating environment"
  validation {
    condition = contains(
      ["dev", "prod", "staging", "local"],
      var.environment
    )
    error_message = "invalid environment variable. Must be one of `dev`, `prod`, `staging`, `local`"
  }

}

variable "instance_id" {
  type        = string
  description = "numerical index identifier for resource uniqueness (e.g 001)"
}

variable "azure_region" {
  type        = string
  description = "numerical index identifier for resource uniqueness (e.g 001)"
}

# ============================== ==============================
# 4. Environment Variables
# ============================== ==============================

variable "address_space" {
  description = "VNet CIDR block (Primary VNet address space.)"
  type        = list(string)
}

variable "network" {
  type = object({
    address_space = list(string)
    subnets = map(object({
      address_prefix = string
    }))
  })
  description = "The corporate network layout specifying the core address spaces and isolated subnet scopes."
}
