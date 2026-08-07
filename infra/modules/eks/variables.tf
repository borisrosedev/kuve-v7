variable "author" {
  type = string
}

variable "env" {
  type = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "Env must of one of the following dev, staging, prod"
  }
  validation {
    condition     = can(regex("^[a-z]+$", var.env))
    error_message = "Env must be written in lowercase"
  }
}

variable "access_config_authentication_mode" {
  type = string
  validation {
    condition     = contains(["CONFIG_MAP", "API", "API_AND_CONFIG_MAP"], var.access_config_authentication_mode)
    error_message = "Authenfication"
  }
}

variable "cluster_subnet_ids" {
  type = set(string)
}

variable "should_be_protected_from_deletion" {
  type    = bool
  default = false
}

variable "sg_ids" {
  type        = set(string)
  default     = []
  description = "Additional security groups for the cluster. Empty means EKS creates its own."
}
