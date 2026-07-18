# terraform/modules/network/variables.tf

# ============================== ==============================
# 1. Common Variables
# ============================== ==============================

variable "project_name" {
  description = "Platform project name"
  type        = string
}

variable "project_owner" {
  description = "Platform owner"
  type        = string
}

variable "project_owner_email" {
  description = "Platform owner email"
  type        = string
}


variable "common_tags" {
  description = "Common platform tags."
  type        = map(string)
}

# ============================== ==============================
# 2. Server & environment Variables
# ============================== ==============================

variable "location" {
  description = "Azure region."
  type        = string
}

variable "region_short" {
  type = string
}

variable "instance_id" {
  type = string
}

variable "environment" {
  type = string
}

# ============================== ==============================
# 3. network & resource Variables
# ============================== ==============================

variable "resource_group_name" {
  description = "Target resource group."
  type        = string
}

variable "address_space" {
  description = "VNet CIDR block (Primary VNet address space.)"
  type        = list(string)
}
