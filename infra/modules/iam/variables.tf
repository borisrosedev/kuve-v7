variable "author" {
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
