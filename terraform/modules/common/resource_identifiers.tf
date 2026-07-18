# terraform/modules/common/resource_identifier.tf

locals {
  resource_identifier = join("-", [
    var.project_name,
    var.environment,
    var.region_short,
    var.instance_id
  ])
}
