# terraform/modules/common/resource_computed_names.tf

locals {
  platform = {
    terraform  = true
    cloud      = "Azure"
    managed_by = "Platform Engineering"
  }

  resource_computed_names = {

    resource_group = join("-", [
      local.resource_type_token.resource_group,
      local.resource_identifier
    ])

    virtual_network = join("-", [
      local.resource_type_token.virtual_network,
      local.resource_identifier
    ])

    subnets = {
      public_subnet = join("-", [
        local.resource_type_token.subnet,
        "public",
        local.resource_identifier
      ])

      private_subnet = join("-", [
        local.resource_type_token.subnet,
        "private",
        local.resource_identifier
      ])

      management_subnet = join("-", [
        local.resource_type_token.subnet,
        "management",
        local.resource_identifier
      ])
    }

    network_security_groups = {
      public_nsg = join("-", [
        local.resource_type_token.network_security_group,
        "public",
        local.resource_identifier
      ])

      private_nsg = join("-", [
        local.resource_type_token.network_security_group,
        "private",
        local.resource_identifier
      ])

      management_nsg = join("-", [
        local.resource_type_token.network_security_group,
        "management",
        local.resource_identifier
      ])

    }
    route_tables = {

      public = join("-", [
        local.resource_type_token.route_table,
        "public",
        local.resource_identifier
      ])

      private = join("-", [
        local.resource_type_token.route_table,
        "private",
        local.resource_identifier
      ])

      management = join("-", [
        local.resource_type_token.route_table,
        "management",
        local.resource_identifier
      ])
    }

    # managed identity
    managed_identity = join("-", [
      local.resource_type_token.managed_identity,
      local.resource_identifier
    ])

    linux_virtual_machine = join("-", [
      local.resource_type_token.linux_virtual_machine,
      local.resource_identifier
    ])

    network_interface = (join("-", [
      local.resource_type_token.network_interface,
      local.resource_identifier
    ]))

    public_ip = join("-", [
      local.resource_type_token.public_ip,
      local.resource_identifier
    ])

    network_interfaces = {
      app = join("-", [
        local.resource_type_token.network_interface,
        "app",
        local.resource_identifier
      ])
    }
  }

}
