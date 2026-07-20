# terraform/modules/compute/outputs.tf

output "network_interface_ids" {
  value = {
    for name, nic in azurerm_network_interface.this :
    name => nic.id
  }
}


output "network_interface_names" {
  value = {
    for name, nic in azurerm_network_interface.this :
    name => nic.name
  }
}
