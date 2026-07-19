# terraform/modules/network/variables.tf
# ============================== ==============================
# 1. Server & environment Variables
# ============================== ==============================

variable "resource_group_name" {
  description = "Target resource group name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

# ============================== ==============================
# 2. network & resource Variables
# ============================== ==============================

# variable "address_space" {
#   description = "VNet CIDR blocks."
#   type        = list(string)
# }

variable "common_tags" {
  description = "Platform standard tags."
  type        = map(string)
}

variable "resource_computed_names" {
  description = "Enterprise resource naming catalogue."

  type = object({
    virtual_network   = string
    public_subnet     = string
    private_subnet    = string
    management_subnet = string
    public_nsg        = string
    private_nsg       = string
    management_nsg    = string
  })
}

variable "network" {
  description = "Complete virtual network configuration."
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
