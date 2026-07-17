# modules/common/variables.tf
# ============================== ==============================
# 1. Common / Global Variables
# ============================== ==============================
variable "project_name" {
  type        = string
  description = "project title"
}

variable "project_owner" {
  type        = string
  description = "name of project owner"
}

variable "project_owner_email" {
  type        = string
  description = "email with which to contact project owner"
}

# ============================== ==============================
# 2. Environment-Specific Variables
# ============================== ==============================

variable "deploy_locally" {
  type        = bool
  description = "toggle to switch deploy target routing between local k3s, kind etc & cloud nodes"
}


variable "instance_numeric" {
  type        = string
  description = "numerical index identifier for resource uniqueness (e.g 001)"
}

variable "environment" {
  type        = string
  description = "active operating environment"
  validation {
    condition = contains(
      ["dev", "prod", "staging", "local"],
      var.environment
    )
    error_message = "invalid environment variable. Must be one of `dev`, `prod`, `staging`, `local`"
  }

}

# ============================== ==============================
# 3. Networking Variables
# ============================== ==============================

# ============================== ==============================
# 4. Compute / Server Variables
# ============================== ==============================

variable "azure_subscription_id" {
  type        = string
  description = "target subscription id for provisioning cloud resources"
}

variable "azure_tenant_id" {
  type        = string
  description = "azure active directory tenant id"
}

variable "region_short" {
  type        = string
  description = "regional shorthand notation for deployment (e.g eus for East US)"
}

# ============================== ==============================
# 5. Security Variables
# ============================== ==============================
