# terraform/modules/network/network_security_rules.tf

resource "azurerm_network_security_rule" "this" {

  for_each = {
    for rule in local.network_security_rules :
    rule.key => rule
  }

  name      = each.value.name
  priority  = each.value.priority
  direction = each.value.direction
  access    = each.value.access

  protocol               = each.value.protocol
  source_port_range      = each.value.source_port_range
  destination_port_range = each.value.destination_port_range

  source_address_prefix      = each.value.source_address_prefix
  destination_address_prefix = each.value.destination_address_prefix
  resource_group_name        = var.resource_group_name

  network_security_group_name = azurerm_network_security_group.this[
    each.value.network_security_group
  ].name

}
