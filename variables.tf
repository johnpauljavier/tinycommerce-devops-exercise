variable "admin_cidr" {
  description = "Approved IPv4 CIDR for administrative SSH access"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && var.admin_cidr != "0.0.0.0/0"
    error_message = "Provide a valid IPv4 CIDR. Unrestricted SSH access (0.0.0.0/0) is not allowed."
  }
}
