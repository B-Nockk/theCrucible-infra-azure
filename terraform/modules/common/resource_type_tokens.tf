# terraform/modules/common/naming.tf

locals {

  resource_type_token = {
    resource_group          = "rg"
    virtual_network         = "vnet"
    subnet                  = "snet"
    network_security_group  = "nsg"
    route_table             = "rt"
    managed_identity        = "mid"
    linux_virtual_machine   = "vm"
    network_interface       = "nic"
    managed_disk            = "disk"
    storage_account         = "st"
    key_vault               = "kv"
    recovery_services_vault = "rsv"
    log_analytics_workspace = "law"
    public_ip               = "pip"
    load_balancer           = "lb"
  }

  # naming_prefix = join("-", [
  #   var.project_name,
  #   var.environment,
  #   var.region_short
  # ])
}
