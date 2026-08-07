variable "ami_id" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "subnet_id" {
  type = string
}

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

variable "instance_public_key" {
  type = string
}

variable "instance_security_group_ids" {
  type = set(string)
}
