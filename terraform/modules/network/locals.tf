# terraform/modules/network/locals.tf

locals {
  resource_names = var.resource_computed_names

  network_security_rules = flatten([
    for nsg_name, nsg in var.network.network_security_groups : [

      for rule_name, rule in nsg.rules : {
        key  = "${nsg_name}-${rule_name}"
        name = rule_name

        network_security_group = nsg_name

        priority  = rule.priority
        direction = rule.direction
        access    = rule.access
        protocol  = rule.protocol

        source_port_range      = rule.source_port_range
        destination_port_range = rule.destination_port_range

        source_address_prefix      = rule.source_address_prefix
        destination_address_prefix = rule.destination_address_prefix
      }
    ]
  ])
}
