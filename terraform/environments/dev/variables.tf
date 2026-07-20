# terraform/environments/dev/variables.tf

# ============================== ==============================
# Common Variables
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
# Server Variables
# ============================== ==============================

variable "region_short" {
  type        = string
  description = "regional shorthand notation for deployment (e.g eus for East US)"
}

# ============================== ==============================
# Environment Variables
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
# Network Variables
# ============================== ==============================

# variable "address_space" {
#   description = "VNet CIDR block (Primary VNet address space.)"
#   type        = list(string)
# }

# terraform/environments/dev/variables.tf
variable "network" {
  description = "Complete enterprise network configuration."

  type = object({

    address_space = list(string)

    subnets = map(object({
      address_prefix = string
    }))

    network_security_groups = map(object({
      rules = map(object({
        priority  = number
        direction = string
        access    = string
        protocol  = string

        source_port_range      = string
        destination_port_range = string

        source_address_prefix      = string
        destination_address_prefix = string
      }))
    }))

    route_tables = map(object({
      routes = map(object({
        address_prefix = string
        next_hop_type  = string
      }))
    }))
  })

}

# ============================== ==============================
# Identity Variables
# ============================== ==============================
variable "identity" {
  description = "Managed identity configuration."
  type = object({
    role_assignments = map(object({
      role_definition_name = string
      scope                = string
    }))
  })
}

# ============================== ==============================
# Identity Variables
# ============================== ==============================

variable "compute" {
  description = "Compute platform configuration."
  type = object({
    vm_size        = string
    admin_username = string

    instances = map(object({
      subnet                = string
      private_ip_allocation = string
    }))
  })

}
