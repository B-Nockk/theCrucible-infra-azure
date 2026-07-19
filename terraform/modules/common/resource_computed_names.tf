# terraform/modules/common/locals.tf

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

}
