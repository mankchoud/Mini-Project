variable "vpc_id" {
  description = "VPC in which to create the security group"
  type        = string

}

variable "name" {
  description = "name of the security group"
  type        = string
  default     = "mini-project-sg"

}

variable "ssh_allowed_cidr" {
  description = "The public IP to be used (real IP) in the form of 203.0.113.10/32"
  type        = string

  validation {
    condition     = can(cidrhost(var.ssh_allowed_cidr, 0))
    error_message = "ssh_allowed_cidr must be a valid CIDR, e.g. 203.0.113.10/32."
  }
  validation {
    condition     = endswith(var.ssh_allowed_cidr, "/32")
    error_message = "ssh_allowed_cidr must be a single IP (/32), never a range like 0.0.0.0/0."
  }

}

