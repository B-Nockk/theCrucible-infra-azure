# modules/compute/variables.tf

# ============================== ==============================
# 1. Common Variables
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
# 2. Compute Variables
# ============================== ==============================

variable "vm" {
  type        = string
  description = "type of virtual machine to provision"
}

variable "image_sku" {
  type        = string
  description = "todo"
}

variable "admin_username" {
  type        = string
  description = "provisioned compute admin"
}
