# modules/common/locals.tf

locals {

  platform = {
    terraform  = true
    cloud      = "Azure"
    managed_by = "Platform Engineering"
  }
}
