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
