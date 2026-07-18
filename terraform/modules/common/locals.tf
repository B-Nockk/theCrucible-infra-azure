# terraform/modules/common/locals.tf

locals {

  platform = {
    terraform  = true
    cloud      = "Azure"
    managed_by = "Platform Engineering"
  }

  resource_names = {

    resource_group = join("-", [
      local.naming.resource_group,
      local.resource_identifier
    ])

    virtual_network = join("-", [
      local.naming.virtual_network,
      local.resource_identifier
    ])

    public_subnet = join("-", [
      local.naming.subnet,
      "public",
      local.resource_identifier
    ])

    private_subnet = join("-", [
      local.naming.subnet,
      "private",
      local.resource_identifier
    ])

    management_subnet = join("-", [
      local.naming.subnet,
      "management",
      local.resource_identifier
    ])

    public_nsg = join("-", [
      local.naming.network_security_group,
      "public",
      local.resource_identifier
    ])

    private_nsg = join("-", [
      local.naming.network_security_group,
      "private",
      local.resource_identifier
    ])

  }

}
