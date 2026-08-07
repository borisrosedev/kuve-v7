variable "region" {
  type        = string
  default     = "eu-west-3"
  description = "My Region"
}

variable "author" {
  type = string
}

variable "project" {
  type = string
}


variable "context" {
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

variable "caller_sg" {
  type = string
}


variable "caller_repo" {
  type = string
}


# ================ NETWORK =================================

variable "vpc_route_table" {
  type = string
}

variable "network_vpc_cird_ipv4" {
  type = string
}

variable "subnet_should_map_public_ip_on_launch" {
  type    = bool
  default = false
}


variable "subnets_count" {
  type = number
}

variable "subnet_availability_zones" {
  type        = list(string)
  description = "Availability zone IDs (e.g. euw3-az1), one per subnet, indexed by count."
}



# ==================== ECR ===============================

variable "repo_name" {
  type = string
}

variable "force_delete_when_existing_images" {
  type = bool
}

variable "encryption_configuration_type" {
  type = string
  validation {
    condition     = contains(["AES", "KMS"], var.encryption_configuration_type)
    error_message = "Encryption Type must be either AES or KMS"
  }
}

# ================== EKS ===================================

variable "access_config_authentication_mode" {
  type = string
  validation {
    condition     = contains(["CONFIG_MAP", "API", "API_AND_CONFIG_MAP"], var.access_config_authentication_mode)
    error_message = "Authenfication"
  }
}

variable "sg_ids" {
  type        = set(string)
  default     = []
  description = "Additional security groups for the cluster. Empty means EKS creates its own."
}

# ======================= EC2 ===========================


variable "instance_public_key" {
  type = string
}

variable "instance_security_group_ids" {
  type = set(string)
}

# ======================= IAM ==========================




variable "iam_policy_document_effect" {
  type        = string
  default     = "Deny"
  description = "Deny|Allow"
  validation {
    condition     = contains(["Deny", "Allow"], var.iam_policy_document_effect)
    error_message = "IAM politicy document effect must be either Deny or Allow"
  }
}

variable "iam_policy_document_actions" {
  type    = set(string)
  default = ["sts:AssumeRole"]
}


variable "iam_policy_description" {
  type = string
}

variable "principal_type" {
  type    = string
  default = "Service"
}

variable "principal_identifiers" {
  type    = set(string)
  default = ["ec2.amazonaws.com"]
}

variable "network_vpc_id" {
  type = string
}


# ================================ DOCKER =================
variable "account_id" {
  type = string
}
